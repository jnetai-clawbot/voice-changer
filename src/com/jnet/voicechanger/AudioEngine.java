package com.jnet.voicechanger;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioPlaybackCaptureConfiguration;
import android.media.AudioRecord;
import android.media.AudioTrack;
import android.media.MediaRecorder;
import android.media.MediaScannerConnection;
import android.media.projection.MediaProjection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/** Captures mic or device audio, runs the Super Matrix voice DSP and monitors/saves the result. */
final class AudioEngine {
    static final int SOURCE_MIC = 0;
    static final int SOURCE_CAPTURE = 1;
    static final int RATE = 16000;

    interface Callback {
        void onStatus(String msg);
        void onClipSaved(Uri uri, String name);
        void onError(String msg);
    }

    private final Context context;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Callback cb;
    private volatile boolean running;
    private volatile boolean monitor = true;
    private volatile boolean recording;
    private AudioRecord record;
    private AudioTrack track;
    private final Object clipLock = new Object();
    private RandomAccessFile clipRaf;
    private File clipTmp;
    private long clipBytes;
    private final VoiceSessionDsp liveDsp = new VoiceSessionDsp();
    private volatile int voiceMode = 0;
    private volatile int voiceEffect = 0;
    private volatile int voiceStrength = 100;
    private volatile int voiceOutput = 100;
    private volatile int voiceAmount = 40;

    void setVoice(int mode, int effect, int strength, int output, int amount) {
        voiceMode = mode;
        voiceEffect = effect;
        voiceStrength = strength;
        voiceOutput = output;
        voiceAmount = amount;
        liveDsp.configure(mode, effect, strength, output, amount);
    }

    AudioEngine(Context ctx, Callback cb) {
        this.context = ctx.getApplicationContext();
        this.cb = cb;
    }

    boolean isRunning() {
        return running;
    }

    boolean isRecording() {
        return recording;
    }

    void setMonitor(boolean on) {
        monitor = on;
        AudioTrack t = track;
        if (t != null) {
            try {
                if (on) t.play();
                else t.pause();
            } catch (Throwable ignored) {
            }
        }
    }

    boolean start(int source, MediaProjection proj) {
        if (running) return false;
        try {
            int minBuf = AudioRecord.getMinBufferSize(RATE, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT);
            int bufBytes = Math.max(minBuf * 4, 8192);
            AudioRecord rec;
            if (source == SOURCE_CAPTURE) {
                if (Build.VERSION.SDK_INT < 29) throw new IllegalStateException("Playback capture needs Android 10+");
                if (proj == null) throw new IllegalStateException("Playback capture permission is not granted");
                rec = PlaybackApi29.create(proj, RATE, bufBytes);
            } else {
                rec = new AudioRecord(MediaRecorder.AudioSource.MIC, RATE,
                        AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT, bufBytes);
            }
            if (rec.getState() != AudioRecord.STATE_INITIALIZED) {
                rec.release();
                throw new IllegalStateException("Audio input is unavailable");
            }

            AudioTrack tr = null;
            try {
                tr = new AudioTrack.Builder()
                        .setAudioAttributes(new AudioAttributes.Builder()
                                .setUsage(AudioAttributes.USAGE_MEDIA)
                                .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build())
                        .setAudioFormat(new AudioFormat.Builder()
                                .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                                .setSampleRate(RATE)
                                .setChannelMask(AudioFormat.CHANNEL_OUT_MONO).build())
                        .setBufferSizeInBytes(bufBytes)
                        .setTransferMode(AudioTrack.MODE_STREAM)
                        .build();
                if (tr.getState() != AudioTrack.STATE_INITIALIZED) {
                    tr.release();
                    tr = null;
                }
            } catch (Throwable ignored) {
                tr = null;
            }
            if (tr != null && monitor) {
                try {
                    tr.play();
                } catch (Throwable ignored) {
                }
            }

            rec.startRecording();
            record = rec;
            track = tr;
            running = true;
            Thread t = new Thread(this::loop, "voice-changer-audio");
            t.start();
            postStatus("Live: " + (source == SOURCE_CAPTURE ? "device audio" : "microphone"));
            return true;
        } catch (Throwable t) {
            postError(t.getMessage() == null ? t.toString() : t.getMessage());
            return false;
        }
    }

    private void loop() {
        short[] buf = new short[960];
        try {
            while (running) {
                int n = record.read(buf, 0, buf.length);
                if (!running) break;
                if (n <= 0) continue;
                // Recording stores the raw microphone audio; the chosen voice is
                // applied in one pass when the clip is finished (Zello preview path).
                if (recording) writeClip(buf, n);
                short[] out = liveDsp.process(buf, 0, n);
                AudioTrack tr = track;
                if (monitor && tr != null) {
                    try {
                        tr.write(out, 0, n);
                    } catch (Throwable ignored) {
                    }
                }
            }
        } catch (Throwable t) {
            if (running) postError("Audio loop stopped: " + t);
        } finally {
            running = false;
        }
    }

    synchronized boolean startClipRecording() {
        if (!running || recording) return false;
        try {
            clipTmp = new File(context.getCacheDir(), "voice_clip_tmp.wav");
            clipRaf = new RandomAccessFile(clipTmp, "rw");
            clipRaf.setLength(0);
            clipRaf.write(new byte[44]);
            clipBytes = 0;
            recording = true;
            postStatus("Recording clip...");
            return true;
        } catch (Throwable t) {
            postError("Can't start recording: " + t.getMessage());
            return false;
        }
    }

    void stopClipRecording() {
        if (!recording) return;
        recording = false;
        File tmp;
        synchronized (clipLock) {
            tmp = clipTmp;
            try {
                if (clipRaf != null) {
                    finalizeWav(clipRaf, clipBytes);
                    clipRaf.close();
                }
            } catch (Throwable ignored) {
            }
            clipRaf = null;
            clipTmp = null;
        }
        if (tmp != null) finalizeAndSaveClip(tmp);
        postStatus("Live");
    }

    private void writeClip(short[] out, int n) {
        synchronized (clipLock) {
            if (!recording || clipRaf == null) return;
            try {
                byte[] bytes = new byte[n * 2];
                for (int i = 0; i < n; i++) {
                    int v = out[i];
                    bytes[i * 2] = (byte) (v & 0xff);
                    bytes[i * 2 + 1] = (byte) ((v >> 8) & 0xff);
                }
                clipRaf.write(bytes);
                clipBytes += bytes.length;
            } catch (Throwable ignored) {
            }
        }
    }

    private static byte[] wavHeader(int rate, long dataLen) {
        long riff = 36 + dataLen;
        long byteRate = rate * 2L;
        byte[] h = new byte[44];
        h[0] = 'R'; h[1] = 'I'; h[2] = 'F'; h[3] = 'F';
        h[4] = (byte) (riff & 0xff); h[5] = (byte) ((riff >> 8) & 0xff); h[6] = (byte) ((riff >> 16) & 0xff); h[7] = (byte) ((riff >> 24) & 0xff);
        h[8] = 'W'; h[9] = 'A'; h[10] = 'V'; h[11] = 'E';
        h[12] = 'f'; h[13] = 'm'; h[14] = 't'; h[15] = ' ';
        h[16] = 16; h[17] = 0; h[18] = 0; h[19] = 0; // fmt chunk size
        h[20] = 1; h[21] = 0; // PCM
        h[22] = 1; h[23] = 0; // mono
        h[24] = (byte) (rate & 0xff); h[25] = (byte) ((rate >> 8) & 0xff); h[26] = (byte) ((rate >> 16) & 0xff); h[27] = (byte) ((rate >> 24) & 0xff);
        h[28] = (byte) (byteRate & 0xff); h[29] = (byte) ((byteRate >> 8) & 0xff); h[30] = (byte) ((byteRate >> 16) & 0xff); h[31] = (byte) ((byteRate >> 24) & 0xff);
        h[32] = 2; h[33] = 0; // block align
        h[34] = 16; h[35] = 0; // bits
        h[36] = 'd'; h[37] = 'a'; h[38] = 't'; h[39] = 'a';
        h[40] = (byte) (dataLen & 0xff); h[41] = (byte) ((dataLen >> 8) & 0xff); h[42] = (byte) ((dataLen >> 16) & 0xff); h[43] = (byte) ((dataLen >> 24) & 0xff);
        return h;
    }

    private static void finalizeWav(RandomAccessFile raf, long dataLen) throws IOException {
        raf.seek(0);
        raf.write(wavHeader(RATE, dataLen));
    }

    /** Reads the raw temp clip, applies the selected voice in 20 ms blocks (Zello preview path), saves WAV. */
    private void finalizeAndSaveClip(File rawTmp) {
        try {
            long dataLen = rawTmp.length() - 44;
            if (dataLen < 2) {
                rawTmp.delete();
                postError("Clip too short");
                return;
            }
            if (dataLen > 4L * 1024 * 1024) dataLen = 4L * 1024 * 1024; // cap at 4 MB
            dataLen &= ~1L;
            int frames = (int) (dataLen / 2);
            short[] pcm = new short[frames];
            try (RandomAccessFile raf = new RandomAccessFile(rawTmp, "r")) {
                raf.seek(44);
                byte[] b = new byte[8192];
                long left = dataLen;
                int idx = 0;
                while (left > 0) {
                    int r = raf.read(b, 0, (int) Math.min(b.length, left));
                    if (r <= 0) break;
                    left -= r;
                    for (int i = 0; i + 1 < r && idx < frames; i += 2) {
                        pcm[idx++] = (short) ((b[i] & 0xff) | (b[i + 1] << 8));
                    }
                }
            }
            int mode = voiceMode;
            if (mode > 0 && frames > 0) {
                VoiceSessionDsp dsp = new VoiceSessionDsp();
                dsp.configure(mode, voiceEffect, voiceStrength, voiceOutput, voiceAmount);
                int off = 0;
                while (off < frames) {
                    int len = Math.min(320, frames - off);
                    dsp.process(pcm, off, len);
                    off += len;
                }
                dsp.close();
            }
            File outTmp = new File(context.getCacheDir(), "voice_clip_out.wav");
            try (RandomAccessFile out = new RandomAccessFile(outTmp, "rw")) {
                out.setLength(0);
                out.write(wavHeader(RATE, frames * 2L));
                byte[] b = new byte[8192];
                int bi = 0;
                for (int i = 0; i < frames; i++) {
                    int v = pcm[i];
                    b[bi++] = (byte) (v & 0xff);
                    b[bi++] = (byte) ((v >> 8) & 0xff);
                    if (bi == b.length) {
                        out.write(b, 0, bi);
                        bi = 0;
                    }
                }
                if (bi > 0) out.write(b, 0, bi);
            }
            saveToMediaStore(outTmp);
            postStatus("Clip saved");
        } catch (Throwable t) {
            postError("Clip processing failed: " + t.getMessage());
        } finally {
            //noinspection ResultOfMethodCallIgnored
            rawTmp.delete();
        }
    }

    private void saveToMediaStore(File tmp) {
        String name = "voice_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) + ".wav";
        try {
            Uri uri;
            if (Build.VERSION.SDK_INT >= 29) {
                uri = ScopedStore.save(context, tmp, name);
            } else {
                uri = legacySave(tmp, name);
            }
            main.post(() -> cb.onClipSaved(uri, name));
        } catch (Throwable t) {
            postError("Saving clip failed: " + t.getMessage());
        } finally {
            //noinspection ResultOfMethodCallIgnored
            tmp.delete();
        }
    }

    private Uri legacySave(File tmp, String name) throws Exception {
        File dir = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MUSIC), "VoiceChanger");
        if (!dir.exists() && !dir.mkdirs()) throw new IOException("cannot create " + dir);
        File outFile = new File(dir, name);
        try (InputStream in = new FileInputStream(tmp); OutputStream os = new FileOutputStream(outFile)) {
            byte[] b = new byte[16384];
            int r;
            while ((r = in.read(b)) > 0) os.write(b, 0, r);
        }
        final Uri[] res = {null};
        final CountDownLatch latch = new CountDownLatch(1);
        MediaScannerConnection.scanFile(context, new String[]{outFile.getAbsolutePath()},
                new String[]{"audio/wav"}, (path, uri) -> {
                    res[0] = uri;
                    latch.countDown();
                });
        latch.await(3, TimeUnit.SECONDS);
        return res[0] != null ? res[0] : Uri.fromFile(outFile);
    }

    /** API 29+ scoped-storage save via MediaStore (separate class for old-Android class loading safety). */
    private static final class ScopedStore {
        static Uri save(Context ctx, File tmp, String name) throws Exception {
            ContentResolver cr = ctx.getContentResolver();
            ContentValues v = new ContentValues();
            v.put(MediaStore.Audio.Media.DISPLAY_NAME, name);
            v.put(MediaStore.Audio.Media.MIME_TYPE, "audio/wav");
            v.put(MediaStore.Audio.Media.RELATIVE_PATH, "Music/VoiceChanger");
            v.put(MediaStore.Audio.Media.IS_PENDING, 1);
            Uri uri = cr.insert(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, v);
            if (uri == null) throw new IOException("MediaStore insert failed");
            try (InputStream in = new FileInputStream(tmp); OutputStream os = cr.openOutputStream(uri)) {
                if (os == null) throw new IOException("MediaStore openOutputStream failed");
                byte[] b = new byte[16384];
                int r;
                while ((r = in.read(b)) > 0) os.write(b, 0, r);
            }
            ContentValues done = new ContentValues();
            done.put(MediaStore.Audio.Media.IS_PENDING, 0);
            cr.update(uri, done, null, null);
            return uri;
        }
    }

    /** API 29+ playback capture (AudioPlaybackCaptureConfiguration). Kept out of main class for API < 29 safety. */
    private static final class PlaybackApi29 {
        static AudioRecord create(MediaProjection proj, int rate, int bufBytes) {
            AudioPlaybackCaptureConfiguration cfg = new AudioPlaybackCaptureConfiguration.Builder(proj)
                    .addMatchingUsage(AudioAttributes.USAGE_MEDIA)
                    .addMatchingUsage(AudioAttributes.USAGE_GAME)
                    .addMatchingUsage(AudioAttributes.USAGE_UNKNOWN)
                    .build();
            AudioFormat fmt = new AudioFormat.Builder()
                    .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                    .setSampleRate(rate)
                    .setChannelMask(AudioFormat.CHANNEL_IN_MONO)
                    .build();
            return new AudioRecord.Builder()
                    .setAudioFormat(fmt)
                    .setBufferSizeInBytes(bufBytes)
                    .setAudioPlaybackCaptureConfig(cfg)
                    .build();
        }
    }

    void stop() {
        if (!running && record == null) return;
        running = false;
        if (recording) {
            recording = false;
            File tmp;
            synchronized (clipLock) {
                tmp = clipTmp;
                try {
                    if (clipRaf != null) {
                        finalizeWav(clipRaf, clipBytes);
                        clipRaf.close();
                    }
                } catch (Throwable ignored) {
                }
                clipRaf = null;
                clipTmp = null;
            }
            if (tmp != null) finalizeAndSaveClip(tmp);
        }
        try {
            if (record != null) record.stop();
        } catch (Throwable ignored) {
        }
        try {
            if (track != null) {
                track.pause();
                track.flush();
                track.release();
            }
        } catch (Throwable ignored) {
        }
        try {
            if (record != null) record.release();
        } catch (Throwable ignored) {
        }
        record = null;
        track = null;
        postStatus("Stopped");
    }

    private void postStatus(String s) {
        main.post(() -> cb.onStatus(s));
    }

    private void postError(String s) {
        main.post(() -> cb.onError(s));
    }
}
