package com.jnet.voicechanger;

import android.Manifest;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.GridLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;

/**
 * Standalone voice changer built on the Super Matrix (SUPERMATRIX v5) ResearchVoice DSP.
 */
public class MainActivity extends Activity {

    static final int[] VOICE_IDS = {1, 3, 4, 22, 21, 2, 5, 6, 7, 8, 9, 10, 11, 12, 23, 24, 25, 26, 27, 28,
            29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41};
    static final String[] VOICE_NAMES = {"Robot", "Privacy Natural", "Privacy Strong", "Privacy Extreme", "Anonymous",
            "Monster", "Alien", "Demon", "Helium", "Giant", "Ghost", "Radio", "AI Synth", "Glitch", "Studio Clean",
            "Warm Broadcast", "Bright Presence", "Deep Narrator", "Velvet Low", "Crystal High", "Bass Robot",
            "Space Droid", "Cyber Chorus", "Haunted Hall", "Cave Giant", "Telephone", "Megaphone", "Walkie Crunch",
            "Vintage Tape", "Underwater", "Dream Shimmer", "Tremor", "Velvet Smooth"};
    static final String[] EFFECT_NAMES = {"Off", "Room Reverb", "Hall Reverb", "Plate Reverb", "Echo", "Slapback",
            "Flanger", "Chorus", "Tremolo", "Vibrato", "Phaser"};
    static final int DEFAULT_VOICE_INDEX = 4; // Anonymous

    static final int REQ_MIC = 1001;
    static final int REQ_CALL = 1002;
    static final int REQ_PROJ = 1003;

    static final int BG = 0xFF0F1115;
    static final int CARD = 0xFF1B1F27;
    static final int ACCENT = 0xFF4F8CFF;
    static final int GREEN = 0xFF2E8B57;
    static final int TXT = 0xFFE8EAF0;
    static final int MUTED = 0xFF9AA3B2;
    static final int DANGER = 0xFFE05555;

    static final int MATCH = ViewGroup.LayoutParams.MATCH_PARENT;
    static final int WRAP = ViewGroup.LayoutParams.WRAP_CONTENT;

    SharedPreferences prefs;
    FrameLayout content;
    TextView tabLive, tabClips, tabDialer;
    int tab = 0;

    AudioEngine engine;
    MediaProjection projection;
    MediaPlayer player;
    Uri playingUri;

    TextView statusText;
    Button startButton;
    Button recButton;

    String dial = "";
    TextView dialText;

    boolean pendingStartMic;
    boolean pendingStartCapture;

    private final Handler mainHandler = new Handler(Looper.getMainLooper());

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        prefs = getSharedPreferences("voicechanger", MODE_PRIVATE);
        VoiceDsp.init();

        engine = new AudioEngine(this, new AudioEngine.Callback() {
            @Override
            public void onStatus(String msg) {
                if (statusText != null) statusText.setText(msg);
                updateLiveButtons();
            }

            @Override
            public void onClipSaved(Uri uri, String name) {
                List<String[]> clips = loadClips();
                clips.add(0, new String[]{uri.toString(), name});
                saveClips(clips);
                Toast.makeText(MainActivity.this, "Clip saved: " + name, Toast.LENGTH_SHORT).show();
                if (tab == 1) showTab(1);
                updateLiveButtons();
            }

            @Override
            public void onError(String msg) {
                if (statusText != null && msg != null && !msg.isEmpty()) statusText.setText(msg);
                if (msg != null) Toast.makeText(MainActivity.this, msg, Toast.LENGTH_LONG).show();
                updateLiveButtons();
            }
        });

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(BG);

        TextView title = text("Voice Changer", TXT, 20, Typeface.BOLD);
        title.setPadding(dp(16), dp(12), dp(16), dp(8));
        root.addView(title, new LinearLayout.LayoutParams(MATCH, WRAP));

        content = new FrameLayout(this);
        root.addView(content, new LinearLayout.LayoutParams(MATCH, 0, 1f));

        LinearLayout nav = new LinearLayout(this);
        nav.setOrientation(LinearLayout.HORIZONTAL);
        nav.setBackgroundColor(CARD);
        tabLive = navButton("Live");
        tabClips = navButton("Clips");
        tabDialer = navButton("Dialer");
        nav.addView(tabLive, new LinearLayout.LayoutParams(0, dp(52), 1f));
        nav.addView(tabClips, new LinearLayout.LayoutParams(0, dp(52), 1f));
        nav.addView(tabDialer, new LinearLayout.LayoutParams(0, dp(52), 1f));
        root.addView(nav, new LinearLayout.LayoutParams(MATCH, WRAP));

        setContentView(root);
        applyDspConfig();
        showTab(0);
    }

    @Override
    protected void onDestroy() {
        try {
            if (engine != null) engine.stop();
        } catch (Throwable ignored) {
        }
        stopPlayback();
        super.onDestroy();
    }

    // ---------------------------------------------------------------- helpers

    private int dp(int v) {
        return Math.round(getResources().getDisplayMetrics().density * v);
    }

    private TextView text(String s, int color, float sp, int style) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextColor(color);
        t.setTextSize(sp);
        if (style != 0) t.setTypeface(null, style);
        return t;
    }

    private TextView section(String s) {
        TextView t = text(s, MUTED, 12, Typeface.BOLD);
        t.setPadding(0, dp(14), 0, dp(4));
        return t;
    }

    private Button button(String label, int color) {
        Button b = new Button(this);
        b.setText(label);
        b.setTextColor(0xFFFFFFFF);
        b.setTextSize(15);
        b.setAllCaps(false);
        b.setBackgroundColor(color);
        b.setPadding(dp(12), 0, dp(12), 0);
        return b;
    }

    private Button smallButton(String label) {
        Button b = new Button(this);
        b.setText(label);
        b.setTextColor(TXT);
        b.setTextSize(12);
        b.setAllCaps(false);
        b.setBackgroundColor(0xFF2A303C);
        b.setPadding(dp(8), 0, dp(8), 0);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(WRAP, dp(38));
        p.setMargins(0, 0, dp(6), 0);
        b.setLayoutParams(p);
        b.setMinimumWidth(0);
        b.setMinWidth(0);
        return b;
    }

    private TextView navButton(String label) {
        TextView t = text(label, MUTED, 14, Typeface.BOLD);
        t.setGravity(Gravity.CENTER);
        t.setOnClickListener(v -> {
            if (label.equals("Live")) showTab(0);
            else if (label.equals("Clips")) showTab(1);
            else showTab(2);
        });
        return t;
    }

    private void showTab(int index) {
        tab = index;
        tabLive.setTextColor(index == 0 ? TXT : MUTED);
        tabClips.setTextColor(index == 1 ? TXT : MUTED);
        tabDialer.setTextColor(index == 2 ? TXT : MUTED);
        statusText = null;
        startButton = null;
        recButton = null;
        dialText = null;
        content.removeAllViews();
        View v;
        if (index == 1) v = buildClipsTab();
        else if (index == 2) v = buildDialerTab();
        else v = buildLiveTab();
        content.addView(v, new FrameLayout.LayoutParams(MATCH, MATCH));
        if (index == 0) updateLiveButtons();
    }

    private void toast(String s) {
        Toast.makeText(this, s, Toast.LENGTH_SHORT).show();
    }

    // ---------------------------------------------------------------- DSP config

    private void applyDspConfig() {
        if (!VoiceDsp.available()) return;
        int vi = prefs.getInt("voice", DEFAULT_VOICE_INDEX);
        vi = Math.max(0, Math.min(VOICE_IDS.length - 1, vi));
        int effect = prefs.getInt("effect", 0);
        int strength = prefs.getInt("strength", 100);
        int output = prefs.getInt("output", 100);
        int amount = prefs.getInt("amount", 40);
        VoiceDsp.configure(VOICE_IDS[vi], effect, strength, output, amount);
    }

    // ---------------------------------------------------------------- Live tab

    private View buildLiveTab() {
        ScrollView sv = new ScrollView(this);
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(14), dp(4), dp(14), dp(24));
        sv.addView(col, new ScrollView.LayoutParams(MATCH, WRAP));

        col.addView(section("VOICE"));
        Spinner voiceSpin = new Spinner(this);
        ArrayAdapter<String> vAdapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, VOICE_NAMES);
        vAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        voiceSpin.setAdapter(vAdapter);
        int vi = prefs.getInt("voice", DEFAULT_VOICE_INDEX);
        voiceSpin.setSelection(Math.max(0, Math.min(VOICE_NAMES.length - 1, vi)));
        voiceSpin.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                prefs.edit().putInt("voice", position).apply();
                applyDspConfig();
            }

            @Override
            public void onNothingSelected(AdapterView<?> parent) {
            }
        });
        col.addView(voiceSpin, new LinearLayout.LayoutParams(MATCH, WRAP));

        col.addView(section("EFFECT"));
        Spinner effectSpin = new Spinner(this);
        ArrayAdapter<String> eAdapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, EFFECT_NAMES);
        eAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        effectSpin.setAdapter(eAdapter);
        int ei = prefs.getInt("effect", 0);
        effectSpin.setSelection(Math.max(0, Math.min(EFFECT_NAMES.length - 1, ei)));
        effectSpin.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                prefs.edit().putInt("effect", position).apply();
                applyDspConfig();
            }

            @Override
            public void onNothingSelected(AdapterView<?> parent) {
            }
        });
        col.addView(effectSpin, new LinearLayout.LayoutParams(MATCH, WRAP));

        col.addView(sliderRow("Effect amount", "amount", 0, 100, 40));
        col.addView(sliderRow("Strength", "strength", 0, 100, 100));
        col.addView(sliderRow("Output volume", "output", 50, 125, 100));

        col.addView(section("AUDIO SOURCE"));
        Spinner sourceSpin = new Spinner(this);
        String[] sources = {"Microphone", "Device audio (playback capture)"};
        ArrayAdapter<String> sAdapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, sources);
        sAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        sourceSpin.setAdapter(sAdapter);
        sourceSpin.setSelection(prefs.getInt("source", 0) == 1 ? 1 : 0);
        sourceSpin.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                prefs.edit().putInt("source", position == 1 ? 1 : 0).apply();
            }

            @Override
            public void onNothingSelected(AdapterView<?> parent) {
            }
        });
        col.addView(sourceSpin, new LinearLayout.LayoutParams(MATCH, WRAP));

        CheckBox monitorCheck = new CheckBox(this);
        monitorCheck.setText("Play changed voice to speaker");
        monitorCheck.setTextColor(TXT);
        monitorCheck.setTextSize(14);
        monitorCheck.setChecked(prefs.getBoolean("monitor", true));
        monitorCheck.setOnCheckedChangeListener((buttonView, isChecked) -> {
            prefs.edit().putBoolean("monitor", isChecked).apply();
            engine.setMonitor(isChecked);
        });
        col.addView(monitorCheck);
        col.addView(text("Use headphones while monitoring to avoid feedback.", MUTED, 12, 0));

        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        startButton = button("Start live", ACCENT);
        startButton.setOnClickListener(v -> {
            if (engine.isRunning()) {
                engine.stop();
                updateLiveButtons();
            } else {
                startFromUi();
            }
        });
        recButton = button("Record clip", 0xFF2A303C);
        recButton.setOnClickListener(v -> {
            if (!engine.isRunning()) return;
            if (engine.isRecording()) engine.stopClipRecording();
            else engine.startClipRecording();
            updateLiveButtons();
        });
        LinearLayout.LayoutParams p1 = new LinearLayout.LayoutParams(0, dp(50), 1f);
        p1.setMargins(0, dp(10), dp(6), 0);
        LinearLayout.LayoutParams p2 = new LinearLayout.LayoutParams(0, dp(50), 1f);
        p2.setMargins(dp(6), dp(10), 0, 0);
        row.addView(startButton, p1);
        row.addView(recButton, p2);
        col.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));

        statusText = text("Idle", MUTED, 13, 0);
        statusText.setPadding(0, dp(8), 0, 0);
        col.addView(statusText);
        if (!VoiceDsp.available()) {
            statusText.setText("DSP engine unavailable");
        }

        updateLiveButtons();
        return sv;
    }

    private View sliderRow(String title, String key, int min, int max, int def) {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        final int start = Math.max(min, Math.min(max, prefs.getInt(key, def)));
        TextView lab = text(title + "  (" + start + ")", MUTED, 13, 0);
        lab.setPadding(0, dp(6), 0, 0);
        SeekBar sb = new SeekBar(this);
        sb.setMax(max - min);
        sb.setProgress(start - min);
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                int val = progress + min;
                prefs.edit().putInt(key, val).apply();
                lab.setText(title + "  (" + val + ")");
                if (fromUser) applyDspConfig();
            }

            @Override
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override
            public void onStopTrackingTouch(SeekBar seekBar) {
                applyDspConfig();
            }
        });
        box.addView(lab);
        box.addView(sb, new LinearLayout.LayoutParams(MATCH, WRAP));
        return box;
    }

    private void startFromUi() {
        int src = prefs.getInt("source", 0);
        if (src == AudioEngine.SOURCE_MIC) {
            if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
                pendingStartMic = true;
                requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, REQ_MIC);
                return;
            }
            startEngine(AudioEngine.SOURCE_MIC);
        } else {
            if (projection == null) {
                pendingStartCapture = true;
                MediaProjectionManager mpm = (MediaProjectionManager) getSystemService(Context.MEDIA_PROJECTION_SERVICE);
                if (mpm == null) {
                    toast("MediaProjection is unavailable");
                    return;
                }
                startActivityForResult(mpm.createScreenCaptureIntent(), REQ_PROJ);
            } else {
                startEngine(AudioEngine.SOURCE_CAPTURE);
            }
        }
    }

    private void startEngine(int source) {
        applyDspConfig();
        engine.setMonitor(prefs.getBoolean("monitor", true));
        boolean ok = engine.start(source, projection);
        if (!ok && statusText != null) statusText.setText("Could not start audio");
        updateLiveButtons();
    }

    private void updateLiveButtons() {
        if (startButton != null) startButton.setText(engine.isRunning() ? "Stop live" : "Start live");
        if (recButton != null) {
            recButton.setEnabled(engine.isRunning());
            recButton.setText(engine.isRecording() ? "Stop & save clip" : "Record clip");
            recButton.setBackgroundColor(engine.isRecording() ? DANGER : 0xFF2A303C);
        }
    }

    // ---------------------------------------------------------------- Clips tab

    private List<String[]> loadClips() {
        List<String[]> out = new ArrayList<>();
        String s = prefs.getString("clips", "");
        if (s == null || s.isEmpty()) return out;
        for (String line : s.split("\n")) {
            int i = line.indexOf('|');
            if (i > 0) out.add(new String[]{line.substring(0, i), line.substring(i + 1)});
        }
        return out;
    }

    private void saveClips(List<String[]> clips) {
        StringBuilder sb = new StringBuilder();
        for (String[] c : clips) {
            if (sb.length() > 0) sb.append('\n');
            sb.append(c[0]).append('|').append(c[1]);
        }
        prefs.edit().putString("clips", sb.toString()).apply();
    }

    private View buildClipsTab() {
        ScrollView sv = new ScrollView(this);
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(14), dp(4), dp(14), dp(24));
        sv.addView(col, new ScrollView.LayoutParams(MATCH, WRAP));

        col.addView(section("SAVED CLIPS"));
        col.addView(text("Stored in Music/VoiceChanger", MUTED, 12, 0));
        List<String[]> clips = loadClips();
        if (clips.isEmpty()) {
            TextView empty = text("No clips yet — record one on the Live tab.", MUTED, 14, 0);
            empty.setPadding(0, dp(16), 0, 0);
            col.addView(empty);
        }
        for (final String[] c : clips) {
            final Uri uri = Uri.parse(c[0]);
            String name = c[1];
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setBackgroundColor(CARD);
            row.setPadding(dp(10), dp(8), dp(10), dp(8));

            row.addView(text(name, TXT, 14, Typeface.BOLD));

            LinearLayout btns = new LinearLayout(this);
            btns.setOrientation(LinearLayout.HORIZONTAL);
            boolean playing = player != null && player.isPlaying() && uri.equals(playingUri);
            Button play = smallButton(playing ? "Stop" : "Play");
            play.setOnClickListener(v -> togglePlay(uri));
            Button share = smallButton("Share");
            share.setOnClickListener(v -> shareClip(uri));
            Button del = smallButton("Delete");
            del.setOnClickListener(v -> deleteClip(uri));
            btns.addView(play);
            btns.addView(share);
            btns.addView(del);
            row.addView(btns);

            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(MATCH, WRAP);
            p.setMargins(0, dp(8), 0, 0);
            col.addView(row, p);
        }
        return sv;
    }

    private void togglePlay(Uri uri) {
        if (player != null) {
            boolean same = uri.equals(playingUri);
            stopPlayback();
            if (same) {
                showTab(1);
                return;
            }
        }
        try {
            MediaPlayer p = new MediaPlayer();
            p.setAudioAttributes(new AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build());
            p.setDataSource(this, uri);
            p.setOnCompletionListener(mp -> {
                stopPlayback();
                if (tab == 1) showTab(1);
            });
            p.prepare();
            p.start();
            player = p;
            playingUri = uri;
            showTab(1);
        } catch (Throwable t) {
            toast("Playback failed: " + t.getMessage());
        }
    }

    private void stopPlayback() {
        MediaPlayer p = player;
        player = null;
        playingUri = null;
        if (p != null) {
            try {
                p.stop();
            } catch (Throwable ignored) {
            }
            try {
                p.release();
            } catch (Throwable ignored) {
            }
        }
    }

    private void shareClip(Uri uri) {
        try {
            Intent i = new Intent(Intent.ACTION_SEND);
            i.setType("audio/wav");
            i.putExtra(Intent.EXTRA_STREAM, uri);
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            startActivity(Intent.createChooser(i, "Share clip"));
        } catch (Throwable t) {
            toast("Share failed: " + t.getMessage());
        }
    }

    private void deleteClip(Uri uri) {
        try {
            getContentResolver().delete(uri, null, null);
        } catch (Throwable ignored) {
        }
        List<String[]> clips = loadClips();
        List<String[]> keep = new ArrayList<>();
        for (String[] c : clips) {
            if (!c[0].equals(uri.toString())) keep.add(c);
        }
        saveClips(keep);
        if (uri.equals(playingUri)) stopPlayback();
        showTab(1);
    }

    // ---------------------------------------------------------------- Dialer tab

    private View buildDialerTab() {
        ScrollView sv = new ScrollView(this);
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(14), dp(4), dp(14), dp(24));
        sv.addView(col, new ScrollView.LayoutParams(MATCH, WRAP));

        col.addView(section("DIALER"));
        dialText = text(dial.isEmpty() ? "Enter number" : dial, TXT, 28, Typeface.BOLD);
        dialText.setGravity(Gravity.CENTER);
        dialText.setPadding(0, dp(12), 0, dp(12));
        col.addView(dialText, new LinearLayout.LayoutParams(MATCH, WRAP));

        GridLayout grid = new GridLayout(this);
        grid.setColumnCount(3);
        String[] keys = {"1", "2", "3", "4", "5", "6", "7", "8", "9", "*", "0", "#"};
        for (final String k : keys) {
            Button b = button(k, 0xFF232A36);
            b.setTextSize(22);
            b.setOnClickListener(v -> {
                if (dial.length() < 24) {
                    dial += k;
                    updateDial();
                }
            });
            GridLayout.LayoutParams gp = new GridLayout.LayoutParams();
            gp.width = 0;
            gp.height = dp(54);
            gp.columnSpec = GridLayout.spec(GridLayout.UNDEFINED, 1, 1f);
            gp.setMargins(dp(3), dp(3), dp(3), dp(3));
            grid.addView(b, gp);
        }
        col.addView(grid, new LinearLayout.LayoutParams(MATCH, WRAP));

        LinearLayout actions = new LinearLayout(this);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        Button delBtn = button("Del", 0xFF232A36);
        delBtn.setOnClickListener(v -> {
            if (!dial.isEmpty()) {
                dial = dial.substring(0, dial.length() - 1);
                updateDial();
            }
        });
        Button callBtn = button("Call", GREEN);
        callBtn.setOnClickListener(v -> onCallPressed());
        Button clearBtn = button("Clear", 0xFF232A36);
        clearBtn.setOnClickListener(v -> {
            dial = "";
            updateDial();
        });
        LinearLayout.LayoutParams a = new LinearLayout.LayoutParams(0, dp(50), 1f);
        a.setMargins(dp(3), dp(8), dp(3), 0);
        actions.addView(delBtn, a);
        LinearLayout.LayoutParams c2 = new LinearLayout.LayoutParams(0, dp(50), 1.4f);
        c2.setMargins(dp(3), dp(8), dp(3), 0);
        actions.addView(callBtn, c2);
        LinearLayout.LayoutParams c3 = new LinearLayout.LayoutParams(0, dp(50), 1f);
        c3.setMargins(dp(3), dp(8), dp(3), 0);
        actions.addView(clearBtn, c3);
        col.addView(actions);

        TextView note = text("Calls are placed with the normal phone app. Android does not let apps change the microphone audio of a cellular call, so live voice changing applies to the Live monitor, recorded clips and captured device audio (and Zello/PTT style apps when captured).", MUTED, 12, 0);
        note.setPadding(0, dp(14), 0, 0);
        col.addView(note);
        return sv;
    }

    private void updateDial() {
        if (dialText != null) dialText.setText(dial.isEmpty() ? "Enter number" : dial);
    }

    private void onCallPressed() {
        if (dial.isEmpty()) {
            toast("Enter a number");
            return;
        }
        if (checkSelfPermission(Manifest.permission.CALL_PHONE) != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(new String[]{Manifest.permission.CALL_PHONE}, REQ_CALL);
            return;
        }
        placeCall();
    }

    private void placeCall() {
        try {
            Intent i = new Intent(Intent.ACTION_CALL, Uri.parse("tel:" + dial));
            startActivity(i);
        } catch (Throwable t) {
            toast("Call failed: " + t.getMessage());
        }
    }

    // ---------------------------------------------------------------- permissions

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == REQ_MIC) {
            if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                if (pendingStartMic) {
                    pendingStartMic = false;
                    startEngine(AudioEngine.SOURCE_MIC);
                }
            } else {
                toast("Microphone permission is required");
            }
        } else if (requestCode == REQ_CALL) {
            if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                placeCall();
            } else {
                toast("Phone permission is required to place calls");
            }
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_PROJ) {
            if (resultCode == RESULT_OK && data != null) {
                MediaProjectionManager mpm = (MediaProjectionManager) getSystemService(Context.MEDIA_PROJECTION_SERVICE);
                if (mpm != null) {
                    projection = mpm.getMediaProjection(resultCode, data);
                }
                if (projection != null) {
                    projection.registerCallback(new MediaProjection.Callback() {
                        @Override
                        public void onStop() {
                            projection = null;
                            if (engine.isRunning()) engine.stop();
                        }
                    }, new Handler(Looper.getMainLooper()));
                    if (pendingStartCapture) {
                        pendingStartCapture = false;
                        startEngine(AudioEngine.SOURCE_CAPTURE);
                    }
                } else {
                    pendingStartCapture = false;
                    toast("Screen capture permission failed");
                }
            } else {
                pendingStartCapture = false;
                toast("Screen capture permission denied");
            }
        }
    }
}
