package com.jnet.voicechanger;

import com.zellolab.research.ResearchVoiceProcessor;

/** Direct wrapper around the Super Matrix (ResearchVoiceProcessor) DSP. */
final class VoiceDsp {
    private VoiceDsp() {
    }

    static boolean init() {
        return true;
    }

    static boolean available() {
        return true;
    }

    static void configure(int voiceId, int effect, int strength, int output, int amount) {
        try {
            ResearchVoiceProcessor.setMode(voiceId);
            ResearchVoiceProcessor.settings(effect, strength, output, amount);
            ResearchVoiceProcessor.setProfile(0);
        } catch (Throwable ignored) {
        }
    }

    static short[] process(short[] buf, int rate) {
        try {
            return ResearchVoiceProcessor.process(buf, rate);
        } catch (Throwable t) {
            return buf;
        }
    }
}
