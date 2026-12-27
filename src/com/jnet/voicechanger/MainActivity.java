package com.jnet.voicechanger;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioAttributes;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.ContactsContract;
import android.telephony.PhoneStateListener;
import android.telephony.TelephonyCallback;
import android.telephony.TelephonyManager;
import android.text.Editable;
import android.text.InputType;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.GridLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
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
    static final int REQ_PROJ = 1003;
    static final int REQ_CONTACTS = 1004;
    static final int REQ_SIM_CALL = 1005;
    static final int REQ_CONTACT_PICK = 1006;
    static final int REQ_PHONE_STATE = 1007;
    static final int REQ_STORAGE = 1008;
    static final String VERSION_NAME = "1.4";

    static final int BG = 0xFF0F1115;
    static final int CARD = 0xFF1B1F27;
    static final int CARD_HI = 0xFF232A36;
    static final int ACCENT = 0xFF4F8CFF;
    static final int GREEN = 0xFF2E8B57;
    static final int TXT = 0xFFE8EAF0;
    static final int MUTED = 0xFF9AA3B2;
    static final int DANGER = 0xFFE05555;

    static final int MATCH = ViewGroup.LayoutParams.MATCH_PARENT;
    static final int WRAP = ViewGroup.LayoutParams.WRAP_CONTENT;

    SharedPreferences prefs;
    FrameLayout content;
    TextView tabLive, tabClips, tabDialer, tabSettings;
    int tab = 0;

    AudioEngine engine;
    SipClient sip;
    MediaProjection projection;
    MediaPlayer player;
    Uri playingUri;
    boolean speakerChanged;
    boolean prevSpeakerOn;

    TextView statusText;
    Button startButton;
    Button recButton;

    EditText dialEdit;
    TextView dialerStatus;
    TextView sipStatus;
    Button callButton;
    TextView redialStatus;

    String dial = "";
    boolean pendingStartMic;
    boolean pendingStartCapture;
    boolean pendingSimCall;
    boolean pendingSipCall;
    boolean pendingPickContact;

    boolean redialActive;
    int redialAttempts;
    int redialMax;
    int redialInterval;
    Runnable redialRunnable;

    TelephonyManager telephony;
    Object callCallback;
    boolean callListenerOn;
    int callState = TelephonyManager.CALL_STATE_IDLE;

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
                clips.add(0, new String[]{uri.toString(), name, ""});
                saveClips(clips);
                Toast.makeText(MainActivity.this, "Clip saved: " + name, Toast.LENGTH_SHORT).show();
                if (tab == 1 || tab == 2) showTab(tab);
                updateLiveButtons();
            }

            @Override
            public void onError(String msg) {
                if (statusText != null && msg != null && !msg.isEmpty()) statusText.setText(msg);
                if (msg != null) Toast.makeText(MainActivity.this, msg, Toast.LENGTH_LONG).show();
                updateLiveButtons();
            }
        });

        sip = new SipClient(this, new SipClient.Listener() {
            @Override
            public void onStatus(String msg) {
                if (sipStatus != null) sipStatus.setText(msg);
            }

            @Override
            public void onRegistered(boolean ok) {
                if (sipStatus != null) sipStatus.setText(ok ? "SIP registered" : "SIP not registered");
            }

            @Override
            public void onCallState(String state) {
                if (sipStatus != null) sipStatus.setText("SIP: " + state);
                if (dialerStatus != null && sip.inCall()) dialerStatus.setText("SIP call: " + state);
                if (callButton != null) callButton.setText(sip.inCall() ? "Hang up" : "Call");
            }
        });
        configureSipFromPrefs();
        telephony = (TelephonyManager) getSystemService(Context.TELEPHONY_SERVICE);
        registerCallListener();

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(BG);

        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(16), dp(10), dp(10), dp(6));
        TextView title = text("Voice Changer", TXT, 20, Typeface.BOLD);
        header.addView(title, new LinearLayout.LayoutParams(0, WRAP, 1f));
        Button gear = button("⚙ Settings", CARD_HI);
        gear.setTextSize(12);
        gear.setOnClickListener(v -> showTab(3));
        LinearLayout.LayoutParams gp = new LinearLayout.LayoutParams(WRAP, dp(38));
        header.addView(gear, gp);
        root.addView(header, new LinearLayout.LayoutParams(MATCH, WRAP));

        content = new FrameLayout(this);
        root.addView(content, new LinearLayout.LayoutParams(MATCH, 0, 1f));

        LinearLayout nav = new LinearLayout(this);
        nav.setOrientation(LinearLayout.HORIZONTAL);
        nav.setBackgroundColor(CARD);
        tabLive = navButton("Live", 0);
        tabClips = navButton("Clips", 1);
        tabDialer = navButton("Dialer", 2);
        tabSettings = navButton("Settings", 3);
        nav.addView(tabLive, new LinearLayout.LayoutParams(0, dp(52), 1f));
        nav.addView(tabClips, new LinearLayout.LayoutParams(0, dp(52), 1f));
        nav.addView(tabDialer, new LinearLayout.LayoutParams(0, dp(52), 1f));
        nav.addView(tabSettings, new LinearLayout.LayoutParams(0, dp(52), 1f));
        root.addView(nav, new LinearLayout.LayoutParams(MATCH, WRAP));

        setContentView(root);
        applyDspConfig();
        showTab(0);
    }

    @Override
    protected void onDestroy() {
        try {
            cancelAutoRedial();
        } catch (Throwable ignored) {
        }
        try {
            unregisterCallListener();
        } catch (Throwable ignored) {
        }
        try {
            if (engine != null) engine.stop();
        } catch (Throwable ignored) {
        }
        try {
            if (sip != null) sip.stop();
        } catch (Throwable ignored) {
        }
        stopPlayback();
        super.onDestroy();
    }

    // ---------------------------------------------------------------- helpers

    private int dp(int v) {
        return Math.round(getResources().getDisplayMetrics().density * v);
    }

    private GradientDrawable roundBg(int color, int radiusDp) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(radiusDp));
        return g;
    }

    private TextView text(String s, int color, float sp, int style) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextColor(color);
        t.setTextSize(sp + 1f);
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
        b.setTextSize(16);
        b.setAllCaps(false);
        b.setBackground(roundBg(color, 10));
        b.setPadding(dp(12), 0, dp(12), 0);
        b.setStateListAnimator(null);
        return b;
    }

    private Button smallButton(String label) {
        Button b = new Button(this);
        b.setText(label);
        b.setTextColor(TXT);
        b.setTextSize(13);
        b.setAllCaps(false);
        b.setBackground(roundBg(CARD_HI, 8));
        b.setPadding(dp(8), 0, dp(8), 0);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(WRAP, dp(38));
        p.setMargins(0, 0, dp(6), 0);
        b.setLayoutParams(p);
        b.setMinimumWidth(0);
        b.setMinWidth(0);
        b.setStateListAnimator(null);
        return b;
    }

    private TextView navButton(String label, int index) {
        TextView t = text(label, MUTED, 13, Typeface.BOLD);
        t.setGravity(Gravity.CENTER);
        t.setOnClickListener(v -> showTab(index));
        return t;
    }

    private void showTab(int index) {
        tab = index;
        tabLive.setTextColor(index == 0 ? TXT : MUTED);
        tabClips.setTextColor(index == 1 ? TXT : MUTED);
        tabDialer.setTextColor(index == 2 ? TXT : MUTED);
        tabSettings.setTextColor(index == 3 ? TXT : MUTED);
        statusText = null;
        startButton = null;
        recButton = null;
        dialEdit = null;
        dialerStatus = null;
        sipStatus = null;
        callButton = null;
        redialStatus = null;
        content.removeAllViews();
        View v;
        if (index == 1) v = buildClipsTab();
        else if (index == 2) v = buildDialerTab();
        else if (index == 3) v = buildSettingsTab();
        else v = buildLiveTab();
        content.addView(v, new FrameLayout.LayoutParams(MATCH, MATCH));
        if (index == 0) updateLiveButtons();
        if (index == 2 && sip.inCall() && callButton != null) callButton.setText("Hang up");
    }

    private void refreshTab() {
        showTab(tab);
    }

    private void toast(String s) {
        Toast.makeText(this, s, Toast.LENGTH_SHORT).show();
    }

    // ---------------------------------------------------------------- DSP config

    private void applyDspConfig() {
        if (!VoiceDsp.available()) return;
        boolean on = prefs.getBoolean("vc_on", true);
        int vi = prefs.getInt("voice", DEFAULT_VOICE_INDEX);
        vi = Math.max(0, Math.min(VOICE_IDS.length - 1, vi));
        int effect = prefs.getInt("effect", 0);
        int strength = prefs.getInt("strength", 100);
        int output = prefs.getInt("output", 100);
        int amount = prefs.getInt("amount", 40);
        int mode = on ? VOICE_IDS[vi] : 0;
        if (engine != null) engine.setVoice(mode, effect, strength, output, amount);
        if (sip != null) sip.setVoice(mode, effect, strength, output, amount);
    }

    // ---------------------------------------------------------------- Live tab

    private View buildLiveTab() {
        ScrollView sv = new ScrollView(this);
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(14), dp(4), dp(14), dp(24));
        sv.addView(col, new ScrollView.LayoutParams(MATCH, WRAP));

        CheckBox vcOn = new CheckBox(this);
        vcOn.setText("Voice changer ON");
        vcOn.setTextColor(TXT);
        vcOn.setTextSize(16);
        vcOn.setChecked(prefs.getBoolean("vc_on", true));
        vcOn.setOnCheckedChangeListener((buttonView, isChecked) -> {
            prefs.edit().putBoolean("vc_on", isChecked).apply();
            applyDspConfig();
        });
        col.addView(vcOn);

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
        String[] sources = Build.VERSION.SDK_INT >= 29
                ? new String[]{"Microphone", "Device audio (playback capture)"}
                : new String[]{"Microphone"};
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
        monitorCheck.setTextSize(15);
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
        recButton = button("Record clip", CARD_HI);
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
        if (Build.VERSION.SDK_INT < 29 && checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(new String[]{Manifest.permission.WRITE_EXTERNAL_STORAGE}, REQ_STORAGE);
            return;
        }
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
            recButton.setBackground(roundBg(engine.isRecording() ? DANGER : CARD_HI, 10));
        }
    }

    // ---------------------------------------------------------------- Clips tab

    private List<String[]> loadClips() {
        List<String[]> out = new ArrayList<>();
        String s = prefs.getString("clips", "");
        if (s == null || s.isEmpty()) return out;
        for (String line : s.split("\n")) {
            String[] parts = line.split("\\|", -1);
            if (parts.length >= 2) {
                String alias = parts.length >= 3 ? parts[2] : "";
                out.add(new String[]{parts[0], parts[1], alias});
            }
        }
        return out;
    }

    private void saveClips(List<String[]> clips) {
        StringBuilder sb = new StringBuilder();
        for (String[] c : clips) {
            String alias = c.length >= 3 && c[2] != null ? c[2] : "";
            alias = alias.replace('|', ' ').replace('\n', ' ');
            if (sb.length() > 0) sb.append('\n');
            sb.append(c[0]).append('|').append(c[1]).append('|').append(alias);
        }
        prefs.edit().putString("clips", sb.toString()).apply();
    }

    private static String clipTitle(String[] c) {
        String alias = c.length >= 3 && c[2] != null ? c[2].trim() : "";
        return alias.isEmpty() ? c[1] : alias;
    }

    private View buildClipsTab() {
        ScrollView sv = new ScrollView(this);
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(14), dp(4), dp(14), dp(24));
        sv.addView(col, new ScrollView.LayoutParams(MATCH, WRAP));

        col.addView(section("SAVED CLIPS"));
        col.addView(text("Stored in Music/VoiceChanger — rename sets an alias only (filename unchanged)", MUTED, 12, 0));
        List<String[]> clips = loadClips();
        if (clips.isEmpty()) {
            TextView empty = text("No clips yet — record one on the Live tab.", MUTED, 14, 0);
            empty.setPadding(0, dp(16), 0, 0);
            col.addView(empty);
        }
        for (final String[] c : clips) {
            final Uri uri = Uri.parse(c[0]);
            String title = clipTitle(c);
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setBackground(roundBg(CARD, 12));
            row.setPadding(dp(10), dp(8), dp(10), dp(8));

            row.addView(text(title, TXT, 14, Typeface.BOLD));
            if (c.length >= 3 && c[2] != null && !c[2].trim().isEmpty()) {
                row.addView(text(c[1], MUTED, 11, 0));
            }

            LinearLayout btns = new LinearLayout(this);
            btns.setOrientation(LinearLayout.HORIZONTAL);
            boolean playing = player != null && player.isPlaying() && uri.equals(playingUri);
            Button play = smallButton(playing ? "⏹" : "▶");
            play.setOnClickListener(v -> togglePlay(uri));
            Button rename = smallButton("Rename");
            rename.setOnClickListener(v -> renameClip(c[0]));
            Button share = smallButton("Share");
            share.setOnClickListener(v -> shareClip(uri));
            Button del = smallButton("Delete");
            del.setOnClickListener(v -> deleteClip(uri));
            btns.addView(play);
            btns.addView(rename);
            btns.addView(share);
            btns.addView(del);
            row.addView(btns);

            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(MATCH, WRAP);
            p.setMargins(0, dp(8), 0, 0);
            col.addView(row, p);
        }
        return sv;
    }

    private void renameClip(String uriStr) {
        List<String[]> clips = loadClips();
        String curAlias = "";
        String fileName = "";
        int idx = -1;
        for (int i = 0; i < clips.size(); i++) {
            if (clips.get(i)[0].equals(uriStr)) {
                idx = i;
                fileName = clips.get(i)[1];
                curAlias = clips.get(i).length >= 3 ? clips.get(i)[2] : "";
                break;
            }
        }
        if (idx < 0) return;
        final EditText input = new EditText(this);
        input.setText(curAlias);
        input.setHint(fileName);
        input.setSingleLine(true);
        int pad = dp(12);
        FrameLayout box = new FrameLayout(this);
        box.setPadding(pad, dp(4), pad, 0);
        box.addView(input);
        final int fi = idx;
        new AlertDialog.Builder(this)
                .setTitle("Rename clip (alias)")
                .setView(box)
                .setPositiveButton("Save", (d, w) -> {
                    List<String[]> list = loadClips();
                    if (fi < list.size()) {
                        list.get(fi)[2] = input.getText().toString().trim();
                        saveClips(list);
                    }
                    refreshTab();
                })
                .setNegativeButton("Cancel", null)
                .setNeutralButton("Clear alias", (d, w) -> {
                    List<String[]> list = loadClips();
                    if (fi < list.size()) {
                        list.get(fi)[2] = "";
                        saveClips(list);
                    }
                    refreshTab();
                })
                .show();
    }

    private void togglePlay(Uri uri) {
        if (player != null) {
            boolean same = uri.equals(playingUri);
            stopPlayback();
            if (same) {
                refreshTab();
                return;
            }
        }
        try {
            if (callActive() && prefs.getBoolean("call_speaker", true)) {
                AudioManager am = (AudioManager) getSystemService(Context.AUDIO_SERVICE);
                if (am != null) {
                    try {
                        prevSpeakerOn = am.isSpeakerphoneOn();
                        speakerChanged = true;
                        am.setSpeakerphoneOn(true);
                    } catch (Throwable ignored) {
                    }
                }
            }
            MediaPlayer p = new MediaPlayer();
            p.setAudioAttributes(new AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build());
            p.setDataSource(this, uri);
            p.setOnCompletionListener(mp -> {
                stopPlayback();
                refreshTab();
            });
            p.prepare();
            p.start();
            player = p;
            playingUri = uri;
            refreshTab();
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
        if (speakerChanged) {
            speakerChanged = false;
            try {
                AudioManager am = (AudioManager) getSystemService(Context.AUDIO_SERVICE);
                if (am != null) am.setSpeakerphoneOn(prevSpeakerOn);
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
            if ("file".equals(uri.getScheme())) {
                String path = uri.getPath();
                if (path != null) new java.io.File(path).delete();
            } else {
                getContentResolver().delete(uri, null, null);
            }
        } catch (Throwable ignored) {
        }
        List<String[]> clips = loadClips();
        List<String[]> keep = new ArrayList<>();
        for (String[] c : clips) {
            if (!c[0].equals(uri.toString())) keep.add(c);
        }
        saveClips(keep);
        if (uri.equals(playingUri)) stopPlayback();
        refreshTab();
    }

    // ---------------------------------------------------------------- Dialer tab

    private EditText editField(String key, String def, String hint, int inputType) {
        EditText e = new EditText(this);
        e.setText(prefs.getString(key, def));
        e.setHint(hint);
        e.setTextColor(TXT);
        e.setHintTextColor(MUTED);
        e.setTextSize(14);
        e.setInputType(inputType);
        e.setSingleLine(true);
        e.setBackground(roundBg(CARD, 10));
        e.setPadding(dp(10), dp(8), dp(10), dp(8));
        e.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            @Override
            public void onTextChanged(CharSequence s, int start, int before, int count) {
            }

            @Override
            public void afterTextChanged(Editable s) {
                prefs.edit().putString(key, s.toString()).apply();
            }
        });
        return e;
    }

    private View buildDialerTab() {
        ScrollView sv = new ScrollView(this);
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(14), dp(4), dp(14), dp(24));
        sv.addView(col, new ScrollView.LayoutParams(MATCH, WRAP));

        col.addView(section("DIALER"));

        Spinner channelSpin = new Spinner(this);
        String[] channels = {"SIM call", "WhatsApp", "Telegram", "SIP call"};
        ArrayAdapter<String> cAdapter = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item, channels);
        cAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        channelSpin.setAdapter(cAdapter);
        int ci = prefs.getInt("dial_channel", 0);
        channelSpin.setSelection(Math.max(0, Math.min(channels.length - 1, ci)));
        channelSpin.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                prefs.edit().putInt("dial_channel", position).apply();
            }

            @Override
            public void onNothingSelected(AdapterView<?> parent) {
            }
        });
        col.addView(channelSpin, new LinearLayout.LayoutParams(MATCH, WRAP));

        LinearLayout numberRow = new LinearLayout(this);
        numberRow.setOrientation(LinearLayout.HORIZONTAL);
        dialEdit = new EditText(this);
        dialEdit.setText(dial);
        dialEdit.setHint("Number or @telegram username");
        dialEdit.setTextColor(TXT);
        dialEdit.setHintTextColor(MUTED);
        dialEdit.setTextSize(22);
        dialEdit.setSingleLine(true);
        dialEdit.setInputType(InputType.TYPE_CLASS_TEXT);
        dialEdit.setBackground(roundBg(CARD, 10));
        dialEdit.setPadding(dp(10), dp(10), dp(10), dp(10));
        dialEdit.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            @Override
            public void onTextChanged(CharSequence s, int start, int before, int count) {
            }

            @Override
            public void afterTextChanged(Editable s) {
                dial = s.toString();
            }
        });
        LinearLayout.LayoutParams ep = new LinearLayout.LayoutParams(0, WRAP, 1f);
        ep.setMargins(0, 0, dp(6), 0);
        numberRow.addView(dialEdit, ep);
        Button contactsBtn = smallButton("Contacts");
        contactsBtn.setOnClickListener(v -> pickContact());
        numberRow.addView(contactsBtn, new LinearLayout.LayoutParams(WRAP, dp(48)));
        col.addView(numberRow, new LinearLayout.LayoutParams(MATCH, WRAP));

        GridLayout grid = new GridLayout(this);
        grid.setColumnCount(3);
        String[] keys = {"1", "2", "3", "4", "5", "6", "7", "8", "9", "*", "0", "#"};
        for (final String k : keys) {
            Button b = button(k, CARD_HI);
            b.setTextSize(24);
            b.setOnClickListener(v -> {
                if (dial.length() < 40) {
                    dial += k;
                    if (dialEdit != null) {
                        dialEdit.setText(dial);
                        dialEdit.setSelection(dial.length());
                    }
                }
            });
            GridLayout.LayoutParams gp = new GridLayout.LayoutParams();
            gp.width = 0;
            gp.height = dp(50);
            gp.columnSpec = GridLayout.spec(GridLayout.UNDEFINED, 1, 1f);
            gp.setMargins(dp(3), dp(3), dp(3), dp(3));
            grid.addView(b, gp);
        }
        col.addView(grid, new LinearLayout.LayoutParams(MATCH, WRAP));

        LinearLayout actions = new LinearLayout(this);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        Button delBtn = button("Del", CARD_HI);
        delBtn.setOnClickListener(v -> {
            if (!dial.isEmpty()) {
                dial = dial.substring(0, dial.length() - 1);
                if (dialEdit != null) {
                    dialEdit.setText(dial);
                    dialEdit.setSelection(dial.length());
                }
            }
        });
        Button clearBtn = button("Clear", CARD_HI);
        clearBtn.setOnClickListener(v -> {
            dial = "";
            if (dialEdit != null) dialEdit.setText("");
        });
        Button stopRedialBtn = button("Stop redial", CARD_HI);
        stopRedialBtn.setOnClickListener(v -> {
            cancelAutoRedial();
            toast("Auto redial stopped");
        });
        LinearLayout.LayoutParams a1 = new LinearLayout.LayoutParams(0, dp(46), 1f);
        a1.setMargins(dp(3), dp(8), dp(3), 0);
        LinearLayout.LayoutParams a2 = new LinearLayout.LayoutParams(0, dp(46), 1f);
        a2.setMargins(dp(3), dp(8), dp(3), 0);
        LinearLayout.LayoutParams a3 = new LinearLayout.LayoutParams(0, dp(46), 1.4f);
        a3.setMargins(dp(3), dp(8), dp(3), 0);
        actions.addView(delBtn, a1);
        actions.addView(clearBtn, a2);
        actions.addView(stopRedialBtn, a3);
        col.addView(actions);

        LinearLayout callRow = new LinearLayout(this);
        callRow.setOrientation(LinearLayout.HORIZONTAL);
        callButton = button("Call", GREEN);
        callButton.setOnClickListener(v -> {
            int channel = prefs.getInt("dial_channel", 0);
            if (channel == 3 && sip.inCall()) {
                sip.hangup();
                cancelAutoRedial();
                return;
            }
            startDialWithAutoRedial();
        });
        Button redialBtn = button("Redial", CARD_HI);
        redialBtn.setOnClickListener(v -> redial());
        LinearLayout.LayoutParams c1 = new LinearLayout.LayoutParams(0, dp(52), 1.5f);
        c1.setMargins(dp(3), dp(8), dp(3), 0);
        LinearLayout.LayoutParams c2 = new LinearLayout.LayoutParams(0, dp(52), 1f);
        c2.setMargins(dp(3), dp(8), dp(3), 0);
        callRow.addView(callButton, c1);
        callRow.addView(redialBtn, c2);
        col.addView(callRow);

        dialerStatus = text("", MUTED, 12, 0);
        dialerStatus.setPadding(0, dp(8), 0, 0);
        col.addView(dialerStatus);
        if (callActive()) dialerStatus.setText("Call active — ▶ soundboard ready");

        col.addView(section("AUTO REDIAL"));
        CheckBox autoRedial = new CheckBox(this);
        autoRedial.setText("Auto redial (enable)");
        autoRedial.setTextColor(TXT);
        autoRedial.setTextSize(15);
        autoRedial.setChecked(prefs.getBoolean("auto_redial", false));
        autoRedial.setOnCheckedChangeListener((buttonView, isChecked) -> {
            prefs.edit().putBoolean("auto_redial", isChecked).apply();
            if (!isChecked) cancelAutoRedial();
        });
        col.addView(autoRedial);

        LinearLayout redialSettings = new LinearLayout(this);
        redialSettings.setOrientation(LinearLayout.HORIZONTAL);
        EditText intervalEdit = editField("redial_interval", "15", "Interval (s)", InputType.TYPE_CLASS_NUMBER);
        EditText maxEdit = editField("redial_max", "5", "Max tries", InputType.TYPE_CLASS_NUMBER);
        LinearLayout.LayoutParams r1 = new LinearLayout.LayoutParams(0, WRAP, 1f);
        r1.setMargins(0, 0, dp(6), 0);
        redialSettings.addView(intervalEdit, r1);
        redialSettings.addView(maxEdit, new LinearLayout.LayoutParams(0, WRAP, 1f));
        col.addView(redialSettings, new LinearLayout.LayoutParams(MATCH, WRAP));

        redialStatus = text("", MUTED, 12, 0);
        redialStatus.setPadding(0, dp(4), 0, 0);
        col.addView(redialStatus);

        CheckBox autoDialPick = new CheckBox(this);
        autoDialPick.setText("Auto dial after picking a contact");
        autoDialPick.setTextColor(TXT);
        autoDialPick.setTextSize(15);
        autoDialPick.setChecked(prefs.getBoolean("auto_dial_pick", false));
        autoDialPick.setOnCheckedChangeListener((buttonView, isChecked) -> prefs.edit().putBoolean("auto_dial_pick", isChecked).apply());
        col.addView(autoDialPick);

        // SIP settings
        col.addView(section("SIP VOIP SETUP"));
        EditText sipUser = editField("sip_user", "", "SIP username", InputType.TYPE_CLASS_TEXT);
        EditText sipPass = editField("sip_pass", "", "SIP password", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        EditText sipServer = editField("sip_domain", "", "Server (sip.example.com)", InputType.TYPE_CLASS_TEXT);
        EditText sipPort = editField("sip_port", "5060", "Port", InputType.TYPE_CLASS_NUMBER);
        Button sipSave = button("Save & Register", ACCENT);
        sipSave.setOnClickListener(v -> {
            saveSipPrefs(sipUser, sipPass, sipServer, sipPort);
            configureSipFromPrefs();
            sip.register();
        });
        col.addView(sipUser, new LinearLayout.LayoutParams(MATCH, WRAP));
        col.addView(sipPass, new LinearLayout.LayoutParams(MATCH, WRAP));
        col.addView(sipServer, new LinearLayout.LayoutParams(MATCH, WRAP));
        col.addView(sipPort, new LinearLayout.LayoutParams(MATCH, WRAP));
        col.addView(sipSave, new LinearLayout.LayoutParams(MATCH, dp(48)));
        sipStatus = text(sip.isRegistered() ? "SIP registered" : "SIP not registered", MUTED, 12, 0);
        sipStatus.setPadding(0, dp(6), 0, 0);
        col.addView(sipStatus);

        // Soundboard
        col.addView(section("SOUNDBOARD — PLAY SAVED CLIPS"));
        TextView sbHint = text("▶ sends the clip into an active SIP call; otherwise it plays over the phone (speakerphone is enabled automatically during a call).", MUTED, 12, 0);
        col.addView(sbHint);
        List<String[]> clips = loadClips();
        if (clips.isEmpty()) {
            TextView empty = text("No saved clips yet — record one on the Live tab.", MUTED, 13, 0);
            empty.setPadding(0, dp(10), 0, 0);
            col.addView(empty);
        }
        for (final String[] c : clips) {
            final Uri uri = Uri.parse(c[0]);
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setBackground(roundBg(CARD, 12));
            row.setPadding(dp(10), dp(6), dp(6), dp(6));
            boolean playing = player != null && player.isPlaying() && uri.equals(playingUri);
            TextView name = text(clipTitle(c), TXT, 14, Typeface.BOLD);
            row.addView(name, new LinearLayout.LayoutParams(0, WRAP, 1f));
            Button play = button((playing || sip.inCall()) ? "▶" : "▶", GREEN);
            play.setTextSize(18);
            play.setOnClickListener(v -> toggleBoardPlay(c));
            LinearLayout.LayoutParams pp = new LinearLayout.LayoutParams(dp(56), dp(42));
            pp.setMargins(dp(6), 0, 0, 0);
            row.addView(play, pp);
            LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(MATCH, WRAP);
            rp.setMargins(0, dp(6), 0, 0);
            col.addView(row, rp);
        }

        TextView note = text("WhatsApp and Telegram expose no public API to start a voice call, so those options open the chat for the number/username (tap the call button there). SIM calls use the normal phone audio; SIP calls send the changed voice through the voice changer. Android blocks apps from altering cellular call audio without root.", MUTED, 12, 0);
        note.setPadding(0, dp(14), 0, 0);
        col.addView(note);

        updateRedialStatus();
        return sv;
    }

    private void toggleBoardPlay(String[] clip) {
        Uri uri = Uri.parse(clip[0]);
        if (sip.inCall()) {
            boolean ok = sip.playClip(uri);
            if (ok) {
                toast("Sending " + clipTitle(clip) + " into SIP call");
            } else {
                toast("No active SIP call");
            }
            return;
        }
        togglePlay(uri);
    }

    private void updateRedialStatus() {
        if (redialStatus == null) return;
        if (redialActive) {
            redialStatus.setText("Auto redial: " + redialAttempts + "/" + redialMax + " every " + redialInterval + "s");
        } else {
            redialStatus.setText("");
        }
    }

    private void saveSipPrefs(EditText user, EditText pass, EditText server, EditText port) {
        int p = 5060;
        try {
            p = Integer.parseInt(port.getText().toString().trim());
        } catch (Throwable ignored) {
        }
        prefs.edit()
                .putString("sip_user", user.getText().toString().trim())
                .putString("sip_pass", pass.getText().toString())
                .putString("sip_domain", server.getText().toString().trim())
                .putInt("sip_port", p > 0 ? p : 5060)
                .apply();
    }

    private void configureSipFromPrefs() {
        if (sip == null) return;
        sip.configure(
                prefs.getString("sip_user", ""),
                prefs.getString("sip_pass", ""),
                prefs.getString("sip_domain", ""),
                prefs.getInt("sip_port", 5060));
    }

    private void pickContact() {
        if (checkSelfPermission(Manifest.permission.READ_CONTACTS) != PackageManager.PERMISSION_GRANTED) {
            pendingPickContact = true;
            requestPermissions(new String[]{Manifest.permission.READ_CONTACTS}, REQ_CONTACTS);
            return;
        }
        launchContactPicker();
    }

    private void launchContactPicker() {
        try {
            Intent i = new Intent(Intent.ACTION_PICK, ContactsContract.CommonDataKinds.Phone.CONTENT_URI);
            startActivityForResult(i, REQ_CONTACT_PICK);
        } catch (Throwable t) {
            toast("Contacts unavailable: " + t.getMessage());
        }
    }

    private void startDialWithAutoRedial() {
        if (dialEdit != null) dial = dialEdit.getText().toString().trim();
        if (dial.isEmpty()) {
            toast("Enter a number");
            return;
        }
        dialNow();
        startAutoRedial();
    }

    private void dialNow() {
        if (dialEdit != null) dial = dialEdit.getText().toString().trim();
        if (dial.isEmpty()) {
            toast("Enter a number");
            return;
        }
        int channel = prefs.getInt("dial_channel", 0);
        prefs.edit().putString("dial_last", dial).putInt("dial_last_channel", channel).apply();
        if (dialerStatus != null) dialerStatus.setText("");
        switch (channel) {
            case 1:
                whatsAppDial(dial);
                break;
            case 2:
                telegramDial(dial);
                break;
            case 3:
                sipDial(dial);
                break;
            default:
                simCall(dial);
                break;
        }
    }

    private void redial() {
        String last = prefs.getString("dial_last", "");
        if (last == null || last.isEmpty()) {
            toast("Nothing to redial");
            return;
        }
        int lastCh = prefs.getInt("dial_last_channel", 0);
        prefs.edit().putInt("dial_channel", lastCh).apply();
        dial = last;
        if (dialEdit != null) dialEdit.setText(last);
        if (sip.inCall()) {
            toast("Hang up the SIP call first");
            return;
        }
        startDialWithAutoRedial();
        refreshTab();
    }

    private void startAutoRedial() {
        cancelAutoRedial();
        if (!prefs.getBoolean("auto_redial", false)) return;
        int interval;
        int max;
        try {
            interval = Integer.parseInt(prefs.getString("redial_interval", "15"));
        } catch (Throwable t) {
            interval = 15;
        }
        try {
            max = Integer.parseInt(prefs.getString("redial_max", "5"));
        } catch (Throwable t) {
            max = 5;
        }
        interval = Math.max(3, interval);
        max = Math.max(2, max);
        redialAttempts = 1;
        redialMax = max;
        redialInterval = interval;
        redialActive = true;
        updateRedialStatus();
        redialRunnable = new Runnable() {
            @Override
            public void run() {
                if (!redialActive) return;
                if (!prefs.getBoolean("auto_redial", false)) {
                    cancelAutoRedial();
                    return;
                }
                redialAttempts++;
                dialNow();
                if (redialAttempts >= redialMax) {
                    cancelAutoRedial();
                    if (redialStatus != null) redialStatus.setText("Auto redial finished (" + redialAttempts + " attempts)");
                } else {
                    updateRedialStatus();
                    mainHandler.postDelayed(this, redialInterval * 1000L);
                }
            }
        };
        mainHandler.postDelayed(redialRunnable, redialInterval * 1000L);
    }

    private void cancelAutoRedial() {
        redialActive = false;
        if (redialRunnable != null) mainHandler.removeCallbacks(redialRunnable);
        redialRunnable = null;
        if (redialStatus != null) redialStatus.setText("");
    }

    // ---------------------------------------------------------------- channel actions

    private void simCall(String number) {
        if (checkSelfPermission(Manifest.permission.CALL_PHONE) != PackageManager.PERMISSION_GRANTED) {
            pendingSimCall = true;
            requestPermissions(new String[]{Manifest.permission.CALL_PHONE}, REQ_SIM_CALL);
            return;
        }
        try {
            Intent i = new Intent(Intent.ACTION_CALL, Uri.fromParts("tel", number, null));
            startActivity(i);
        } catch (Throwable t) {
            toast("Call failed: " + t.getMessage());
        }
    }

    private void whatsAppDial(String raw) {
        String digits = digitsOnly(raw);
        if (digits.isEmpty()) {
            toast("Enter a phone number for WhatsApp");
            return;
        }
        Uri uri = Uri.parse("https://wa.me/" + digits);
        try {
            Intent i = new Intent(Intent.ACTION_VIEW, uri);
            i.setPackage("com.whatsapp");
            startActivity(i);
        } catch (ActivityNotFoundException e) {
            try {
                startActivity(new Intent(Intent.ACTION_VIEW, uri));
            } catch (Throwable t) {
                toast("WhatsApp is not installed");
            }
        } catch (Throwable t) {
            toast("WhatsApp failed: " + t.getMessage());
        }
    }

    private void telegramDial(String raw) {
        String v = raw == null ? "" : raw.trim();
        if (v.isEmpty()) {
            toast("Enter @username or phone");
            return;
        }
        Uri uri;
        if (v.startsWith("@") || v.matches(".*[A-Za-z_].*")) {
            String u = v.startsWith("@") ? v.substring(1) : v;
            uri = Uri.parse("tg://resolve?domain=" + Uri.encode(u));
        } else {
            String digits = digitsOnly(v);
            if (digits.isEmpty()) {
                toast("Enter @username or phone");
                return;
            }
            uri = Uri.parse("tg://resolve?phone=" + digits);
        }
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, uri));
        } catch (ActivityNotFoundException e) {
            toast("Telegram is not installed");
        } catch (Throwable t) {
            toast("Telegram failed: " + t.getMessage());
        }
    }

    private void sipDial(String target) {
        if (sip.inCall()) {
            sip.hangup();
            return;
        }
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            pendingSipCall = true;
            requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, REQ_MIC);
            return;
        }
        configureSipFromPrefs();
        sip.makeCall(target);
    }

    private boolean callActive() {
        return callState == TelephonyManager.CALL_STATE_OFFHOOK;
    }

    private static String digitsOnly(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c >= '0' && c <= '9') sb.append(c);
        }
        String d = sb.toString();
        while (d.startsWith("0")) d = d.substring(1);
        return d;
    }

    // ---------------------------------------------------------------- Settings tab

    private View buildSettingsTab() {
        ScrollView sv = new ScrollView(this);
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(14), dp(4), dp(14), dp(24));
        sv.addView(col, new ScrollView.LayoutParams(MATCH, WRAP));

        col.addView(section("VOICE CHANGER"));
        CheckBox vcOn = new CheckBox(this);
        vcOn.setText("Voice changer ON");
        vcOn.setTextColor(TXT);
        vcOn.setTextSize(15);
        vcOn.setChecked(prefs.getBoolean("vc_on", true));
        vcOn.setOnCheckedChangeListener((buttonView, isChecked) -> {
            prefs.edit().putBoolean("vc_on", isChecked).apply();
            applyDspConfig();
        });
        col.addView(vcOn);

        CheckBox monitor = new CheckBox(this);
        monitor.setText("Monitor changed voice to speaker");
        monitor.setTextColor(TXT);
        monitor.setTextSize(15);
        monitor.setChecked(prefs.getBoolean("monitor", true));
        monitor.setOnCheckedChangeListener((buttonView, isChecked) -> {
            prefs.edit().putBoolean("monitor", isChecked).apply();
            engine.setMonitor(isChecked);
        });
        col.addView(monitor);

        col.addView(text("Voice, effect, strength, output and audio source are on the Live tab.", MUTED, 12, 0));

        col.addView(section("CALLS & INCOMING CALLS"));
        CheckBox callSpeaker = new CheckBox(this);
        callSpeaker.setText("Speakerphone for soundboard clips during calls");
        callSpeaker.setTextColor(TXT);
        callSpeaker.setTextSize(15);
        callSpeaker.setChecked(prefs.getBoolean("call_speaker", true));
        callSpeaker.setOnCheckedChangeListener((buttonView, isChecked) -> prefs.edit().putBoolean("call_speaker", isChecked).apply());
        col.addView(callSpeaker);

        CheckBox incSoundboard = new CheckBox(this);
        incSoundboard.setText("Soundboard usable on incoming calls");
        incSoundboard.setTextColor(TXT);
        incSoundboard.setTextSize(15);
        incSoundboard.setChecked(prefs.getBoolean("inc_soundboard", true));
        incSoundboard.setOnCheckedChangeListener((buttonView, isChecked) -> prefs.edit().putBoolean("inc_soundboard", isChecked).apply());
        col.addView(incSoundboard);

        boolean psGranted = checkSelfPermission(Manifest.permission.READ_PHONE_STATE) == PackageManager.PERMISSION_GRANTED;
        if (psGranted) {
            registerCallListener();
            col.addView(text("Call detection: ON" + (callActive() ? " — call active" : ""), MUTED, 12, 0));
        } else {
            Button enable = button("Enable call detection (phone state)", ACCENT);
            enable.setOnClickListener(v -> requestPermissions(new String[]{Manifest.permission.READ_PHONE_STATE}, REQ_PHONE_STATE));
            col.addView(enable, new LinearLayout.LayoutParams(MATCH, dp(46)));
            col.addView(text("Needed to detect incoming/active calls for the soundboard.", MUTED, 12, 0));
        }

        col.addView(section("AUTO REDIAL"));
        CheckBox autoRedial = new CheckBox(this);
        autoRedial.setText("Auto redial (enable)");
        autoRedial.setTextColor(TXT);
        autoRedial.setTextSize(15);
        autoRedial.setChecked(prefs.getBoolean("auto_redial", false));
        autoRedial.setOnCheckedChangeListener((buttonView, isChecked) -> {
            prefs.edit().putBoolean("auto_redial", isChecked).apply();
            if (!isChecked) cancelAutoRedial();
        });
        col.addView(autoRedial);
        LinearLayout redialSettings = new LinearLayout(this);
        redialSettings.setOrientation(LinearLayout.HORIZONTAL);
        EditText intervalEdit = editField("redial_interval", "15", "Interval (s)", InputType.TYPE_CLASS_NUMBER);
        EditText maxEdit = editField("redial_max", "5", "Max tries", InputType.TYPE_CLASS_NUMBER);
        LinearLayout.LayoutParams r1 = new LinearLayout.LayoutParams(0, WRAP, 1f);
        r1.setMargins(0, 0, dp(6), 0);
        redialSettings.addView(intervalEdit, r1);
        redialSettings.addView(maxEdit, new LinearLayout.LayoutParams(0, WRAP, 1f));
        col.addView(redialSettings, new LinearLayout.LayoutParams(MATCH, WRAP));
        CheckBox autoDialPick = new CheckBox(this);
        autoDialPick.setText("Auto dial after picking a contact");
        autoDialPick.setTextColor(TXT);
        autoDialPick.setTextSize(15);
        autoDialPick.setChecked(prefs.getBoolean("auto_dial_pick", false));
        autoDialPick.setOnCheckedChangeListener((buttonView, isChecked) -> prefs.edit().putBoolean("auto_dial_pick", isChecked).apply());
        col.addView(autoDialPick);

        col.addView(section("SIP VOIP SETUP"));
        EditText sipUser = editField("sip_user", "", "SIP username", InputType.TYPE_CLASS_TEXT);
        EditText sipPass = editField("sip_pass", "", "SIP password", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        EditText sipServer = editField("sip_domain", "", "Server (sip.example.com)", InputType.TYPE_CLASS_TEXT);
        EditText sipPort = editField("sip_port", "5060", "Port", InputType.TYPE_CLASS_NUMBER);
        Button sipSave = button("Save & Register", ACCENT);
        sipSave.setOnClickListener(v -> {
            saveSipPrefs(sipUser, sipPass, sipServer, sipPort);
            configureSipFromPrefs();
            sip.register();
        });
        col.addView(sipUser, new LinearLayout.LayoutParams(MATCH, WRAP));
        col.addView(sipPass, new LinearLayout.LayoutParams(MATCH, WRAP));
        col.addView(sipServer, new LinearLayout.LayoutParams(MATCH, WRAP));
        col.addView(sipPort, new LinearLayout.LayoutParams(MATCH, WRAP));
        col.addView(sipSave, new LinearLayout.LayoutParams(MATCH, dp(48)));
        sipStatus = text(sip.isRegistered() ? "SIP registered" : "SIP not registered", MUTED, 12, 0);
        sipStatus.setPadding(0, dp(6), 0, 0);
        col.addView(sipStatus);

        col.addView(section("ABOUT"));
        TextView about = text("Voice Changer v" + VERSION_NAME + "\nMade by J-Net 2026\njnetai.com", TXT, 13, 0);
        about.setLineSpacing(dp(3), 1f);
        col.addView(about);
        Button siteBtn = button("Open jnetai.com", CARD_HI);
        siteBtn.setOnClickListener(v -> openUrl("https://jnetai.com"));
        LinearLayout.LayoutParams sbp = new LinearLayout.LayoutParams(MATCH, dp(44));
        sbp.setMargins(0, dp(6), 0, 0);
        col.addView(siteBtn, sbp);
        Button shareLinkBtn = button("Share link", CARD_HI);
        shareLinkBtn.setOnClickListener(v -> shareAppLink());
        LinearLayout.LayoutParams shp = new LinearLayout.LayoutParams(MATCH, dp(44));
        shp.setMargins(0, dp(6), 0, 0);
        col.addView(shareLinkBtn, shp);
        Button updateBtn = button("Check for updates", ACCENT);
        updateBtn.setOnClickListener(v -> checkForUpdates());
        LinearLayout.LayoutParams ubp = new LinearLayout.LayoutParams(MATCH, dp(48));
        ubp.setMargins(0, dp(8), 0, 0);
        col.addView(updateBtn, ubp);
        col.addView(text("Current version " + VERSION_NAME + " (Voice DSP from Super Matrix, 33 voices, Anonymous default).", MUTED, 12, 0));

        return sv;
    }

    private void openUrl(String url) {
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
        } catch (Throwable t) {
            toast("No browser available");
        }
    }

    private void shareAppLink() {
        try {
            Intent i = new Intent(Intent.ACTION_SEND);
            i.setType("text/plain");
            i.putExtra(Intent.EXTRA_SUBJECT, "Voice Changer by J-Net");
            i.putExtra(Intent.EXTRA_TEXT,
                    "Try Voice Changer by J-Net: https://github.com/jnetai-clawbot/voice-changer/releases/latest — jnetai.com");
            startActivity(Intent.createChooser(i, "Share app link"));
        } catch (Throwable t) {
            toast("Share failed");
        }
    }

    private static int compareVersions(String a, String b) {
        String[] pa = a.replaceFirst("^v", "").split("\\.");
        String[] pb = b.replaceFirst("^v", "").split("\\.");
        int n = Math.max(pa.length, pb.length);
        for (int i = 0; i < n; i++) {
            int x = 0, y = 0;
            try {
                x = i < pa.length ? Integer.parseInt(pa[i].replaceAll("[^0-9].*$", "")) : 0;
            } catch (Throwable ignored) {
            }
            try {
                y = i < pb.length ? Integer.parseInt(pb[i].replaceAll("[^0-9].*$", "")) : 0;
            } catch (Throwable ignored) {
            }
            if (x != y) return x < y ? -1 : 1;
        }
        return 0;
    }

    private void checkForUpdates() {
        toast("Checking for updates...");
        new Thread(() -> {
            String latest = null;
            String url = "";
            try {
                HttpURLConnection c = (HttpURLConnection) new URL(
                        "https://api.github.com/repos/jnetai-clawbot/voice-changer/releases/latest").openConnection();
                c.setConnectTimeout(15000);
                c.setReadTimeout(15000);
                c.setRequestProperty("Accept", "application/vnd.github+json");
                c.setRequestProperty("User-Agent", "VoiceChanger/" + VERSION_NAME);
                if (c.getResponseCode() == 200) {
                    BufferedReader r = new BufferedReader(new InputStreamReader(c.getInputStream()));
                    StringBuilder sb = new StringBuilder();
                    String line;
                    while ((line = r.readLine()) != null) sb.append(line);
                    r.close();
                    JSONObject o = new JSONObject(sb.toString());
                    latest = o.optString("tag_name", "");
                    JSONArray assets = o.optJSONArray("assets");
                    if (assets != null && assets.length() > 0) {
                        url = assets.getJSONObject(0).optString("browser_download_url", "");
                    }
                    if (url.isEmpty()) url = o.optString("html_url", "");
                }
                c.disconnect();
            } catch (Throwable ignored) {
            }
            final String fLatest = latest;
            final String fUrl = url;
            mainHandler.post(() -> {
                if (fLatest == null || fLatest.isEmpty()) {
                    toast("Update check failed — no connection");
                    return;
                }
                if (compareVersions(fLatest, VERSION_NAME) > 0) {
                    new AlertDialog.Builder(MainActivity.this)
                            .setTitle("Update available")
                            .setMessage("Version " + fLatest + " is available (you have v" + VERSION_NAME + ").")
                            .setPositiveButton("Download", (d, w) -> {
                                if (!fUrl.isEmpty()) openUrl(fUrl);
                            })
                            .setNegativeButton("Later", null)
                            .show();
                } else {
                    new AlertDialog.Builder(MainActivity.this)
                            .setTitle("Up to date")
                            .setMessage("You are on the latest version (v" + VERSION_NAME + ").")
                            .setPositiveButton("OK", null)
                            .show();
                }
            });
        }, "update-check").start();
    }

    // ---------------------------------------------------------------- telephony

    private final class CallCallback31 extends TelephonyCallback implements TelephonyCallback.CallStateListener {
        @Override
        public void onCallStateChanged(int state) {
            handleCallState(state);
        }
    }

    @SuppressWarnings("deprecation")
    private void registerCallListener() {
        if (callListenerOn || telephony == null) return;
        if (checkSelfPermission(Manifest.permission.READ_PHONE_STATE) != PackageManager.PERMISSION_GRANTED) return;
        try {
            if (Build.VERSION.SDK_INT >= 31) {
                CallCallback31 cb = new CallCallback31();
                telephony.registerTelephonyCallback(getMainExecutor(), cb);
                callCallback = cb;
            } else {
                PhoneStateListener l = new PhoneStateListener() {
                    @Override
                    public void onCallStateChanged(int state, String phoneNumber) {
                        handleCallState(state);
                    }
                };
                telephony.listen(l, PhoneStateListener.LISTEN_CALL_STATE);
                callCallback = l;
            }
            callListenerOn = true;
        } catch (Throwable ignored) {
        }
    }

    @SuppressWarnings("deprecation")
    private void unregisterCallListener() {
        if (!callListenerOn || telephony == null) return;
        try {
            if (Build.VERSION.SDK_INT >= 31 && callCallback instanceof TelephonyCallback) {
                telephony.unregisterTelephonyCallback((TelephonyCallback) callCallback);
            } else if (callCallback instanceof PhoneStateListener) {
                telephony.listen((PhoneStateListener) callCallback, PhoneStateListener.LISTEN_NONE);
            }
        } catch (Throwable ignored) {
        }
        callCallback = null;
        callListenerOn = false;
    }

    private void handleCallState(int state) {
        callState = state;
        final String s;
        if (state == TelephonyManager.CALL_STATE_RINGING) {
            s = "Incoming call — soundboard ready";
        } else if (state == TelephonyManager.CALL_STATE_OFFHOOK) {
            s = "Call active — ▶ soundboard ready";
        } else {
            s = "";
        }
        mainHandler.post(() -> {
            if (dialerStatus != null && !s.isEmpty()) dialerStatus.setText(s);
        });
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
                } else if (pendingSipCall) {
                    pendingSipCall = false;
                    sipDial(dial);
                }
            } else {
                toast("Microphone permission is required");
            }
        } else if (requestCode == REQ_SIM_CALL) {
            if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                if (pendingSimCall) {
                    pendingSimCall = false;
                    simCall(dial);
                }
            } else {
                toast("Phone permission is required to place calls");
            }
        } else if (requestCode == REQ_CONTACTS) {
            if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                if (pendingPickContact) {
                    pendingPickContact = false;
                    launchContactPicker();
                }
            } else {
                toast("Contacts permission is required");
            }
        } else if (requestCode == REQ_STORAGE) {
            if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                startFromUi();
            } else {
                toast("Storage permission is required to save clips on this Android version");
            }
        } else if (requestCode == REQ_PHONE_STATE) {
            if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                registerCallListener();
                refreshTab();
            } else {
                toast("Phone state permission is required for call detection");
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
        } else if (requestCode == REQ_CONTACT_PICK) {
            if (resultCode == RESULT_OK && data != null && data.getData() != null) {
                Cursor c = null;
                try {
                    c = getContentResolver().query(data.getData(),
                            new String[]{ContactsContract.CommonDataKinds.Phone.NUMBER}, null, null, null);
                    if (c != null && c.moveToFirst()) {
                        String num = c.getString(0);
                        if (num != null) {
                            dial = num.replaceAll("[\\s\\-()]", "");
                            if (dialEdit != null) dialEdit.setText(dial);
                            if (prefs.getBoolean("auto_dial_pick", false)) {
                                startDialWithAutoRedial();
                            } else if (dialerStatus != null) {
                                dialerStatus.setText("Picked " + dial);
                            }
                        }
                    }
                } catch (Throwable t) {
                    toast("Contact read failed: " + t.getMessage());
                } finally {
                    if (c != null) {
                        try {
                            c.close();
                        } catch (Throwable ignored) {
                        }
                    }
                }
            }
        }
    }
}
