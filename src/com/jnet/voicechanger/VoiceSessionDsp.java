package com.jnet.voicechanger;

import com.zellolab.research.ResearchVoiceParameters;
import com.zellolab.research.ResearchVoiceSession;

/**
 * Voice processing via ResearchVoiceSession directly — the same path the Zello
 * mod preview uses (configure once, process in 20 ms blocks).
 */
final class VoiceSessionDsp {
    static final int RATE = 16000;

    private ResearchVoiceSession session;
    private int mode = -1;
    private int effect = -1;
    private int strength = -1;
    private int output = -1;
    private int amount = -1;

    synchronized void configure(int mode, int effect, int strength, int output, int amount) {
        if (this.mode == mode && this.effect == effect && this.strength == strength
                && this.output == output && this.amount == amount) {
            return;
        }
        this.mode = mode;
        this.effect = effect;
        this.strength = strength;
        this.output = output;
        this.amount = amount;
        try {
            if (session != null) {
                session.close();
                session = null;
            }
            if (mode > 0) {
                ResearchVoiceSession s = new ResearchVoiceSession();
                s.configure(mode, RATE, 0, effect, strength, output, amount,
                        ResearchVoiceParameters.factory(mode));
                session = s;
            }
        } catch (Throwable t) {
            session = null;
        }
    }

    synchronized short[] process(short[] buf, int offset, int length) {
        if (session == null) return buf;
        try {
            return session.process(buf, offset, length);
        } catch (Throwable t) {
            return buf;
        }
    }

    synchronized void close() {
        try {
            if (session != null) session.close();
        } catch (Throwable ignored) {
        }
        session = null;
        mode = -1;
        effect = -1;
        strength = -1;
        output = -1;
        amount = -1;
    }
}
