package com.jnet.voicechanger;

import java.lang.reflect.Method;

/** Thin wrapper around the Super Matrix (ResearchVoiceProcessor) DSP. */
final class VoiceDsp {
    private static boolean ready;
    private static Method mSetMode;
    private static Method mSetProfile;
    private static Method mSettings;
    private static Method mProcess;

    private VoiceDsp() {
    }

    static synchronized boolean init() {
        if (ready) return true;
        try {
            Class<?> c = Class.forName("com.zellolab.research.ResearchVoiceProcessor");
            mSetMode = c.getMethod("setMode", int.class);
            mSetProfile = c.getMethod("setProfile", int.class);
            mSettings = c.getMethod("settings", int.class, int.class, int.class, int.class);
            mProcess = c.getMethod("process", short[].class, int.class);
            ready = true;
        } catch (Throwable t) {
            ready = false;
        }
        return ready;
    }

    static synchronized boolean available() {
        return ready;
    }

    static synchronized void configure(int voiceId, int effect, int strength, int output, int amount) {
        if (!ready) return;
        try {
            mSetMode.invoke(null, voiceId);
            mSettings.invoke(null, effect, strength, output, amount);
            mSetProfile.invoke(null, 0);
        } catch (Throwable ignored) {
        }
    }

    static synchronized short[] process(short[] buf, int rate) {
        if (!ready) return buf;
        try {
            return (short[]) mProcess.invoke(null, buf, rate);
        } catch (Throwable t) {
            return buf;
        }
    }
}
