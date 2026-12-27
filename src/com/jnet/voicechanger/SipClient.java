package com.jnet.voicechanger;

import android.content.Context;
import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioRecord;
import android.media.AudioTrack;
import android.media.MediaRecorder;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.NetworkInterface;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Random;

/**
 * Minimal SIP (UDP) + RTP (PCMU / G.711 mu-law) client for outbound voice calls.
 * The microphone is processed through the VoiceDsp voice changer before being sent via RTP.
 */
final class SipClient {
    interface Listener {
        void onStatus(String status);
        void onRegistered(boolean ok);
        void onCallState(String state); // "Calling", "Ringing", "In call", "Ended", error text
    }

    private static final int MIC_RATE = 16000;
    private static final int RTP_RATE = 8000;

    private final Handler main = new Handler(Looper.getMainLooper());
    private final Listener listener;
    private final Context context;

    private String user = "";
    private String pass = "";
    private String domain = "";
    private int port = 5060;
    private String localIp = "127.0.0.1";

    private DatagramSocket sigSock;
    private DatagramSocket rtpSock;
    private Thread rxSig;
    private Thread rxRtp;
    private Thread txAudio;
    private volatile boolean sigRun;
    private volatile boolean inCall;
    private volatile boolean registered;

    private String regCallId = randHex(12);
    private String regTag = randHex(8);
    private int regCseq = 0;

    private String callCallId;
    private String callTag;
    private String callTarget;
    private String callToHeader;
    private int callCseq = 0;
    private String inviteBranch;

    private int rtpLocalPort;
    private InetSocketAddress rtpRemote;
    private int rtpSeq = Math.abs(new Random().nextInt(60000)) + 1;
    private int rtpTs = new Random().nextInt();
    private int ssrc = new Random().nextInt() & 0x7fffffff;
    private AudioRecord audioRec;
    private AudioTrack audioTrack;
    private final Object clipLock = new Object();
    private short[] clipPcm;
    private int clipPos;
    private volatile boolean clipActive;
    private final VoiceSessionDsp txDsp = new VoiceSessionDsp();

    void setVoice(int mode, int effect, int strength, int output, int amount) {
        txDsp.configure(mode, effect, strength, output, amount);
    }

    SipClient(Context ctx, Listener l) {
        this.context = ctx.getApplicationContext();
        this.listener = l;
    }

    void configure(String u, String p, String d, int pt) {
        this.user = u == null ? "" : u.trim();
        this.pass = p == null ? "" : p;
        String dm = d == null ? "" : d.trim();
        // allow "host:port" in the domain field
        if (dm.contains(":") && pt == 5060) {
            int i = dm.lastIndexOf(':');
            String p2 = dm.substring(i + 1);
            try {
                int parsed = Integer.parseInt(p2);
                pt = parsed;
                dm = dm.substring(0, i);
            } catch (NumberFormatException ignored) {
            }
        }
        this.domain = dm;
        this.port = pt > 0 ? pt : 5060;
    }

    boolean isRegistered() {
        return registered;
    }

    boolean inCall() {
        return inCall;
    }

    // ------------------------------------------------------------ lifecycle

    private void ensureStarted() {
        if (sigRun) return;
        localIp = findLocalIp();
        try {
            sigSock = new DatagramSocket();
        } catch (Exception e) {
            status("SIP socket error: " + e.getMessage());
            return;
        }
        sigRun = true;
        rxSig = new Thread(this::sigLoop, "sip-rx");
        rxSig.start();
    }

    void stop() {
        if (inCall) hangup();
        sigRun = false;
        try {
            if (sigSock != null) sigSock.close();
        } catch (Throwable ignored) {
        }
        sigSock = null;
        registered = false;
    }

    void register() {
        if (user.isEmpty() || domain.isEmpty()) {
            status("Enter SIP username and server first");
            return;
        }
        ensureStarted();
        new Thread(() -> {
            regCallId = randHex(12);
            regTag = randHex(8);
            regCseq = 1;
            registered = false;
            send(buildRegister(null));
            status("Registering " + user + "@" + domain + "...");
        }, "sip-register").start();
    }

    void makeCall(String target) {
        if (target == null || target.trim().isEmpty()) {
            status("Enter a number or SIP user");
            return;
        }
        if (inCall) {
            status("Already in a SIP call");
            return;
        }
        if (user.isEmpty() || domain.isEmpty()) {
            status("Configure SIP settings first");
            return;
        }
        ensureStarted();
        final String t = target.trim();
        new Thread(() -> {
            try {
                callTarget = t;
                callCallId = randHex(14);
                callTag = randHex(8);
                callCseq = 1;
                inviteBranch = "z9hG4bK" + randHex(16);
                callToHeader = null;
                rtpSock = new DatagramSocket(0);
                rtpLocalPort = rtpSock.getLocalPort();
                inCall = true;
                postCallState("Calling");
                send(buildInvite(t, null, inviteBranch, callCseq));
            } catch (Throwable e) {
                endCall("Call failed: " + e.getMessage());
            }
        }, "sip-invite").start();
    }

    void hangup() {
        if (!inCall) return;
        try {
            send(buildBye());
        } catch (Throwable ignored) {
        }
        endCall("Call ended");
    }

    private void endCall(String state) {
        boolean was = inCall;
        inCall = false;
        try {
            if (audioRec != null) {
                audioRec.stop();
                audioRec.release();
            }
        } catch (Throwable ignored) {
        }
        try {
            if (audioTrack != null) {
                audioTrack.stop();
                audioTrack.release();
            }
        } catch (Throwable ignored) {
        }
        audioRec = null;
        audioTrack = null;
        try {
            if (rtpSock != null) rtpSock.close();
        } catch (Throwable ignored) {
        }
        rtpSock = null;
        rtpRemote = null;
        synchronized (clipLock) {
            clipActive = false;
            clipPcm = null;
            clipPos = 0;
        }
        postCallState(state);
    }

    // ------------------------------------------------------------ signalling

    private void sigLoop() {
        byte[] buf = new byte[16384];
        while (sigRun) {
            try {
                DatagramPacket p = new DatagramPacket(buf, buf.length);
                sigSock.receive(p);
                String msg = new String(p.getData(), 0, p.getLength());
                handleMessage(msg);
            } catch (Throwable e) {
                if (sigRun) {
                    // keep listening unless socket closed
                    if (sigSock == null || sigSock.isClosed()) break;
                }
            }
        }
    }

    private void handleMessage(String msg) {
        String[] parts = msg.split("\r\n\r\n", 2);
        String head = parts[0];
        String body = parts.length > 1 ? parts[1] : "";
        String[] lines = head.split("\r\n");
        if (lines.length == 0) return;
        String first = lines[0];
        if (first.startsWith("SIP/2.0")) {
            // response
            int code = 0;
            try {
                code = Integer.parseInt(first.split(" ")[1]);
            } catch (Throwable ignored) {
            }
            Map<String, String> h = headers(lines);
            String cseq = h.get("cseq");
            String method = "";
            int cseqNum = 0;
            if (cseq != null) {
                String[] cs = cseq.trim().split("\\s+");
                if (cs.length >= 2) {
                    try {
                        cseqNum = Integer.parseInt(cs[0]);
                    } catch (Throwable ignored) {
                    }
                    method = cs[1].toUpperCase(Locale.ROOT);
                }
            }
            if ("REGISTER".equals(method)) {
                handleRegisterResponse(code, h);
            } else if ("INVITE".equals(method)) {
                handleInviteResponse(code, h, body);
            } else if ("BYE".equals(method)) {
                if (code >= 200) endCall("Call ended");
            }
            return;
        }
        // request from server/peer
        String method = first.split(" ")[0].toUpperCase(Locale.ROOT);
        Map<String, String> h = headers(lines);
        if ("BYE".equals(method)) {
            replyOk(lines);
            if (inCall) endCall("Call ended");
        } else if ("OPTIONS".equals(method)) {
            replyOk(lines);
        } else if ("INVITE".equals(method)) {
            replyStatus(lines, "486 Busy Here");
        } else if ("CANCEL".equals(method)) {
            replyOk(lines);
        }
    }

    private void handleRegisterResponse(int code, Map<String, String> h) {
        if (code == 200) {
            registered = true;
            main.post(() -> listener.onRegistered(true));
            status("SIP registered");
        } else if (code == 401 || code == 407) {
            String ch = code == 407 ? h.get("proxy-authenticate") : h.get("www-authenticate");
            String auth = buildAuthHeader(ch, "REGISTER", "sip:" + domain, code == 407);
            if (auth == null) {
                status("SIP auth failed (bad challenge)");
                return;
            }
            regCseq++;
            send(buildRegister(auth));
        } else if (code >= 300) {
            registered = false;
            main.post(() -> listener.onRegistered(false));
            status("SIP register failed: " + code);
        }
    }

    private void handleInviteResponse(int code, Map<String, String> h, String body) {
        if (code == 100 || code == 180 || code == 183) {
            postCallState(code == 100 ? "Calling" : "Ringing");
            return;
        }
        if (code == 401 || code == 407) {
            sendAckForResponse(h);
            String ch = code == 407 ? h.get("proxy-authenticate") : h.get("www-authenticate");
            String auth = buildAuthHeader(ch, "INVITE", "sip:" + callTarget + "@" + domain, code == 407);
            if (auth == null) {
                endCall("Call failed: bad SIP challenge");
                return;
            }
            callCseq++;
            inviteBranch = "z9hG4bK" + randHex(16);
            String to = h.get("to");
            if (to != null) callToHeader = to;
            send(buildInvite(callTarget, auth, inviteBranch, callCseq));
            return;
        }
        if (code >= 200 && code < 300) {
            String to = h.get("to");
            if (to != null) callToHeader = to;
            sendAckForOk();
            parseRemoteSdp(body);
            if (rtpRemote == null) {
                endCall("Call failed: no RTP endpoint in SDP");
                return;
            }
            postCallState("In call");
            startCallAudio();
            return;
        }
        if (code >= 300) {
            sendAckForResponse(h);
            endCall("Call failed: " + code);
        }
    }

    private void replyOk(String[] requestLines) {
        replyStatus(requestLines, "200 OK");
    }

    private void replyStatus(String[] requestLines, String codeLine) {
        Map<String, String> h = headers(requestLines);
        StringBuilder sb = new StringBuilder();
        sb.append("SIP/2.0 ").append(codeLine).append("\r\n");
        copyHeader(sb, requestLines, "via");
        copyHeader(sb, requestLines, "from");
        String to = h.get("to");
        if (to != null && !to.contains("tag=")) to += ";tag=" + randHex(8);
        sb.append("To: ").append(to == null ? "" : to).append("\r\n");
        copyHeader(sb, requestLines, "call-id");
        copyHeader(sb, requestLines, "cseq");
        sb.append("Content-Length: 0\r\n\r\n");
        send(sb.toString());
    }

    private static void copyHeader(StringBuilder sb, String[] lines, String name) {
        for (int i = 1; i < lines.length; i++) {
            int c = lines[i].indexOf(':');
            if (c > 0 && lines[i].substring(0, c).trim().equalsIgnoreCase(name)) {
                sb.append(lines[i]).append("\r\n");
                return;
            }
        }
    }

    private String buildRegister(String auth) {
        String uri = "sip:" + domain;
        StringBuilder sb = new StringBuilder();
        sb.append("REGISTER ").append(uri).append(" SIP/2.0\r\n");
        sb.append("Via: SIP/2.0/UDP ").append(localIp).append(":").append(localPort()).append(";rport;branch=z9hG4bK").append(randHex(16)).append("\r\n");
        sb.append("Max-Forwards: 70\r\n");
        sb.append("From: <sip:").append(user).append("@").append(domain).append(">;tag=").append(regTag).append("\r\n");
        sb.append("To: <sip:").append(user).append("@").append(domain).append(">\r\n");
        sb.append("Call-ID: ").append(regCallId).append("\r\n");
        sb.append("CSeq: ").append(regCseq).append(" REGISTER\r\n");
        sb.append("Contact: <sip:").append(user).append("@").append(localIp).append(":").append(localPort()).append(">\r\n");
        sb.append("Expires: 300\r\n");
        sb.append("User-Agent: JNetVoiceChanger\r\n");
        if (auth != null) sb.append(auth).append("\r\n");
        sb.append("Content-Length: 0\r\n\r\n");
        return sb.toString();
    }

    private String buildInvite(String target, String auth, String branch, int cseq) {
        rtpSeq = Math.abs(new Random().nextInt(60000)) + 1;
        rtpTs = new Random().nextInt();
        String sdp = "v=0\r\n"
                + "o=vc 1 1 IN IP4 " + localIp + "\r\n"
                + "s=VoiceChanger\r\n"
                + "c=IN IP4 " + localIp + "\r\n"
                + "t=0 0\r\n"
                + "m=audio " + rtpLocalPort + " RTP/AVP 0\r\n"
                + "a=rtpmap:0 PCMU/8000\r\n"
                + "a=sendrecv\r\n";
        StringBuilder sb = new StringBuilder();
        sb.append("INVITE sip:").append(target).append("@").append(domain).append(" SIP/2.0\r\n");
        sb.append("Via: SIP/2.0/UDP ").append(localIp).append(":").append(localPort()).append(";rport;branch=").append(branch).append("\r\n");
        sb.append("Max-Forwards: 70\r\n");
        sb.append("From: <sip:").append(user).append("@").append(domain).append(">;tag=").append(callTag).append("\r\n");
        sb.append("To: <sip:").append(target).append("@").append(domain).append(">\r\n");
        sb.append("Call-ID: ").append(callCallId).append("\r\n");
        sb.append("CSeq: ").append(cseq).append(" INVITE\r\n");
        sb.append("Contact: <sip:").append(user).append("@").append(localIp).append(":").append(localPort()).append(">\r\n");
        sb.append("Allow: INVITE, ACK, BYE, CANCEL, OPTIONS\r\n");
        sb.append("User-Agent: JNetVoiceChanger\r\n");
        if (auth != null) sb.append(auth).append("\r\n");
        sb.append("Content-Type: application/sdp\r\n");
        sb.append("Content-Length: ").append(sdp.getBytes().length).append("\r\n\r\n");
        sb.append(sdp);
        return sb.toString();
    }

    private String buildBye() {
        StringBuilder sb = new StringBuilder();
        sb.append("BYE sip:").append(callTarget).append("@").append(domain).append(" SIP/2.0\r\n");
        sb.append("Via: SIP/2.0/UDP ").append(localIp).append(":").append(localPort()).append(";rport;branch=z9hG4bK").append(randHex(16)).append("\r\n");
        sb.append("Max-Forwards: 70\r\n");
        sb.append("From: <sip:").append(user).append("@").append(domain).append(">;tag=").append(callTag).append("\r\n");
        sb.append("To: ").append(callToHeader != null ? callToHeader : "<sip:" + callTarget + "@" + domain + ">").append("\r\n");
        sb.append("Call-ID: ").append(callCallId).append("\r\n");
        sb.append("CSeq: ").append(++callCseq).append(" BYE\r\n");
        sb.append("User-Agent: JNetVoiceChanger\r\n");
        sb.append("Content-Length: 0\r\n\r\n");
        return sb.toString();
    }

    private void sendAckForOk() {
        StringBuilder sb = new StringBuilder();
        sb.append("ACK sip:").append(callTarget).append("@").append(domain).append(" SIP/2.0\r\n");
        sb.append("Via: SIP/2.0/UDP ").append(localIp).append(":").append(localPort()).append(";rport;branch=z9hG4bK").append(randHex(16)).append("\r\n");
        sb.append("Max-Forwards: 70\r\n");
        sb.append("From: <sip:").append(user).append("@").append(domain).append(">;tag=").append(callTag).append("\r\n");
        sb.append("To: ").append(callToHeader != null ? callToHeader : "<sip:" + callTarget + "@" + domain + ">").append("\r\n");
        sb.append("Call-ID: ").append(callCallId).append("\r\n");
        sb.append("CSeq: ").append(callCseq).append(" ACK\r\n");
        sb.append("Content-Length: 0\r\n\r\n");
        send(sb.toString());
    }

    private void sendAckForResponse(Map<String, String> h) {
        String to = h.get("to");
        StringBuilder sb = new StringBuilder();
        sb.append("ACK sip:").append(callTarget).append("@").append(domain).append(" SIP/2.0\r\n");
        sb.append("Via: SIP/2.0/UDP ").append(localIp).append(":").append(localPort()).append(";rport;branch=").append(inviteBranch).append("\r\n");
        sb.append("Max-Forwards: 70\r\n");
        sb.append("From: <sip:").append(user).append("@").append(domain).append(">;tag=").append(callTag).append("\r\n");
        sb.append("To: ").append(to != null ? to : "<sip:" + callTarget + "@" + domain + ">").append("\r\n");
        sb.append("Call-ID: ").append(callCallId).append("\r\n");
        sb.append("CSeq: ").append(callCseq).append(" ACK\r\n");
        sb.append("Content-Length: 0\r\n\r\n");
        send(sb.toString());
    }

    private void send(String msg) {
        try {
            if (sigSock == null) return;
            byte[] b = msg.getBytes("UTF-8");
            sigSock.send(new DatagramPacket(b, b.length, InetAddress.getByName(domain), port));
        } catch (Throwable t) {
            status("SIP send error: " + t.getMessage());
        }
    }

    private int localPort() {
        return sigSock == null ? 0 : sigSock.getLocalPort();
    }

    // ------------------------------------------------------------ helpers

    private static Map<String, String> headers(String[] lines) {
        Map<String, String> m = new HashMap<>();
        for (int i = 1; i < lines.length; i++) {
            int c = lines[i].indexOf(':');
            if (c > 0) {
                String k = lines[i].substring(0, c).trim().toLowerCase(Locale.ROOT);
                m.put(k, lines[i].substring(c + 1).trim());
            }
        }
        return m;
    }

    private static Map<String, String> digestParams(String challenge) {
        Map<String, String> m = new HashMap<>();
        if (challenge == null) return m;
        int i = challenge.toLowerCase(Locale.ROOT).indexOf("digest");
        String s = i >= 0 ? challenge.substring(i + 6) : challenge;
        int p = 0;
        while (p < s.length()) {
            int eq = s.indexOf('=', p);
            if (eq < 0) break;
            String key = s.substring(p, eq).trim().toLowerCase(Locale.ROOT).replace(",", "").trim();
            int q1 = s.indexOf('"', eq);
            if (q1 < 0) break;
            int q2 = s.indexOf('"', q1 + 1);
            if (q2 < 0) break;
            m.put(key, s.substring(q1 + 1, q2));
            int comma = s.indexOf(',', q2);
            if (comma < 0) break;
            p = comma + 1;
        }
        return m;
    }

    private String buildAuthHeader(String challenge, String method, String uri, boolean proxy) {
        Map<String, String> p = digestParams(challenge);
        String realm = p.get("realm");
        String nonce = p.get("nonce");
        if (realm == null || nonce == null) return null;
        String algorithm = p.get("algorithm");
        String qop = p.get("qop");
        String ha1 = md5(user + ":" + realm + ":" + pass);
        String ha2 = md5(method + ":" + uri);
        String response;
        String nc = "00000001";
        String cnonce = randHex(8);
        boolean useQop = qop != null && qop.toLowerCase(Locale.ROOT).contains("auth");
        if (useQop) {
            response = md5(ha1 + ":" + nonce + ":" + nc + ":" + cnonce + ":auth:" + ha2);
        } else {
            response = md5(ha1 + ":" + nonce + ":" + ha2);
        }
        StringBuilder sb = new StringBuilder();
        sb.append(proxy ? "Proxy-Authorization" : "Authorization").append(": Digest username=\"").append(user).append("\"");
        sb.append(", realm=\"").append(realm).append("\"");
        sb.append(", nonce=\"").append(nonce).append("\"");
        sb.append(", uri=\"").append(uri).append("\"");
        sb.append(", response=\"").append(response).append("\"");
        if (p.get("opaque") != null) sb.append(", opaque=\"").append(p.get("opaque")).append("\"");
        if (algorithm != null) sb.append(", algorithm=").append(algorithm);
        if (useQop) sb.append(", qop=auth, nc=").append(nc).append(", cnonce=\"").append(cnonce).append("\"");
        return sb.toString();
    }

    private void parseRemoteSdp(String body) {
        String ip = null;
        int rport = -1;
        for (String line : body.split("\r\n|\\n")) {
            line = line.trim();
            if (line.startsWith("c=IN IP4 ")) {
                ip = line.substring(9).trim();
            } else if (line.startsWith("m=audio ")) {
                String[] a = line.split("\\s+");
                if (a.length >= 2) {
                    try {
                        rport = Integer.parseInt(a[1]);
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
        if (ip != null && rport > 0) {
            rtpRemote = new InetSocketAddress(ip, rport);
        }
    }

    private static String findLocalIp() {
        try {
            Enumeration<NetworkInterface> ifs = NetworkInterface.getNetworkInterfaces();
            while (ifs.hasMoreElements()) {
                NetworkInterface ni = ifs.nextElement();
                if (!ni.isUp() || ni.isLoopback()) continue;
                for (Enumeration<InetAddress> as = ni.getInetAddresses(); as.hasMoreElements(); ) {
                    InetAddress a = as.nextElement();
                    if (a instanceof Inet4Address && a.isSiteLocalAddress()) {
                        return a.getHostAddress();
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return "127.0.0.1";
    }

    private static String md5(String s) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] d = md.digest(s.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : d) sb.append(String.format(Locale.ROOT, "%02x", b & 0xff));
            return sb.toString();
        } catch (Throwable t) {
            return "";
        }
    }

    private static String randHex(int n) {
        Random r = new Random();
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < n; i++) sb.append(Integer.toHexString(r.nextInt(16)));
        return sb.toString();
    }

    private void status(String s) {
        main.post(() -> listener.onStatus(s));
    }

    private void postCallState(String s) {
        main.post(() -> listener.onCallState(s));
    }

    /** Sends a saved WAV clip into the active SIP call (replaces mic for its duration). */
    boolean playClip(Uri uri) {
        if (!inCall) return false;
        new Thread(() -> {
            try {
                InputStream in = context.getContentResolver().openInputStream(uri);
                if (in == null) throw new IOException("cannot open clip");
                ByteArrayOutputStream bos = new ByteArrayOutputStream();
                byte[] b = new byte[8192];
                int r;
                while ((r = in.read(b)) > 0) bos.write(b, 0, r);
                in.close();
                short[] pcm = wavToPcm16k(bos.toByteArray());
                if (pcm == null || pcm.length == 0) {
                    status("Clip format not supported");
                    return;
                }
                synchronized (clipLock) {
                    clipPcm = pcm;
                    clipPos = 0;
                    clipActive = true;
                }
                status("Sending clip into call");
            } catch (Throwable t) {
                status("Clip send failed: " + t.getMessage());
            }
        }, "sip-clip").start();
        return true;
    }

    /** Parses a mono/stereo PCM16 WAV into 16 kHz mono samples. */
    private static short[] wavToPcm16k(byte[] wav) {
        if (wav.length < 44 || wav[0] != 'R' || wav[1] != 'I' || wav[2] != 'F' || wav[3] != 'F'
                || wav[8] != 'W' || wav[9] != 'A' || wav[10] != 'V' || wav[11] != 'E') {
            return null;
        }
        int pos = 12;
        int fmt = 1, channels = 1, rate = 16000, bits = 16;
        int dataOff = -1;
        int dataLen = 0;
        while (pos + 8 <= wav.length) {
            String id = new String(wav, pos, 4);
            int size = (wav[pos + 4] & 0xff) | ((wav[pos + 5] & 0xff) << 8) | ((wav[pos + 6] & 0xff) << 16) | ((wav[pos + 7] & 0xff) << 24);
            pos += 8;
            if (id.equals("fmt ") && pos + 16 <= wav.length) {
                fmt = (wav[pos] & 0xff) | ((wav[pos + 1] & 0xff) << 8);
                channels = (wav[pos + 2] & 0xff) | ((wav[pos + 3] & 0xff) << 8);
                rate = (wav[pos + 4] & 0xff) | ((wav[pos + 5] & 0xff) << 8) | ((wav[pos + 6] & 0xff) << 16) | ((wav[pos + 7] & 0xff) << 24);
                bits = (wav[pos + 14] & 0xff) | ((wav[pos + 15] & 0xff) << 8);
            } else if (id.equals("data")) {
                dataOff = pos;
                dataLen = size;
                break;
            }
            pos += size + (size & 1);
        }
        if (dataOff < 0 || fmt != 1 || bits != 16 || channels < 1) return null;
        if (dataOff + dataLen > wav.length || dataLen <= 0) dataLen = wav.length - dataOff;
        int frames = dataLen / (2 * channels);
        if (frames <= 0) return null;
        short[] mono = new short[frames];
        for (int i = 0; i < frames; i++) {
            int off = dataOff + i * 2 * channels;
            mono[i] = (short) ((wav[off] & 0xff) | (wav[off + 1] << 8));
        }
        if (rate == 16000) return mono;
        int outLen = (int) Math.round(frames * (16000.0 / rate));
        short[] out = new short[Math.max(1, outLen)];
        for (int i = 0; i < out.length; i++) {
            double src = i * (double) rate / 16000.0;
            int i0 = (int) Math.floor(src);
            int i1 = Math.min(frames - 1, i0 + 1);
            double f = src - i0;
            if (i0 >= frames) {
                out[i] = 0;
            } else {
                out[i] = (short) Math.round(mono[i0] * (1.0 - f) + mono[i1] * f);
            }
        }
        return out;
    }

    // ------------------------------------------------------------ RTP audio

    private void startCallAudio() {
        try {
            int outMin = AudioTrack.getMinBufferSize(RTP_RATE, AudioFormat.CHANNEL_OUT_MONO, AudioFormat.ENCODING_PCM_16BIT);
            audioTrack = new AudioTrack.Builder()
                    .setAudioAttributes(new AudioAttributes.Builder()
                            .setUsage(AudioAttributes.USAGE_VOICE_COMMUNICATION)
                            .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build())
                    .setAudioFormat(new AudioFormat.Builder()
                            .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                            .setSampleRate(RTP_RATE)
                            .setChannelMask(AudioFormat.CHANNEL_OUT_MONO).build())
                    .setBufferSizeInBytes(Math.max(outMin, 4096))
                    .setTransferMode(AudioTrack.MODE_STREAM).build();
            audioTrack.play();

            int inMin = AudioRecord.getMinBufferSize(MIC_RATE, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT);
            audioRec = new AudioRecord(MediaRecorder.AudioSource.VOICE_COMMUNICATION, MIC_RATE,
                    AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT, Math.max(inMin * 2, 8192));
            if (audioRec.getState() != AudioRecord.STATE_INITIALIZED) {
                endCall("Call audio unavailable");
                return;
            }
            audioRec.startRecording();
            rxRtp = new Thread(this::rtpRxLoop, "sip-rtp-rx");
            rxRtp.start();
            txAudio = new Thread(this::audioTxLoop, "sip-rtp-tx");
            txAudio.start();
        } catch (Throwable t) {
            endCall("Call audio failed: " + t.getMessage());
        }
    }

    private void rtpRxLoop() {
        byte[] b = new byte[2048];
        while (inCall && rtpSock != null) {
            try {
                DatagramPacket p = new DatagramPacket(b, b.length);
                rtpSock.receive(p);
                if (p.getLength() < 12) continue;
                int pt = b[1] & 0x7f;
                if (pt != 0) continue; // only PCMU
                int off = 12 + 4 * (b[0] & 0x0f);
                int len = p.getLength() - off;
                if (len <= 0) continue;
                short[] pcm = new short[len];
                for (int i = 0; i < len; i++) pcm[i] = ulawDecode(b[off + i] & 0xff);
                AudioTrack t = audioTrack;
                if (t != null) t.write(pcm, 0, pcm.length);
            } catch (Throwable e) {
                if (!inCall || rtpSock == null || rtpSock.isClosed()) break;
            }
        }
    }

    private void audioTxLoop() {
        short[] buf = new short[320]; // 20 ms at 16 kHz
        while (inCall && audioRec != null) {
            try {
                int n = audioRec.read(buf, 0, buf.length);
                if (n <= 0) continue;
                short[] in = n == buf.length ? buf : Arrays.copyOf(buf, n);
                short[] clipChunk = null;
                synchronized (clipLock) {
                    if (clipActive && clipPcm != null && clipPos < clipPcm.length) {
                        clipChunk = new short[n];
                        int copy = Math.min(n, clipPcm.length - clipPos);
                        System.arraycopy(clipPcm, clipPos, clipChunk, 0, copy);
                        clipPos += copy;
                        if (clipPos >= clipPcm.length) clipActive = false;
                    }
                }
                short[] out = clipChunk != null ? clipChunk : txDsp.process(in, 0, n);
                int m = n / 2;
                byte[] payload = new byte[m];
                for (int i = 0; i < m; i++) {
                    int s = ((int) out[i * 2] + (int) out[i * 2 + 1]) / 2;
                    payload[i] = ulawEncode((short) s);
                }
                byte[] pkt = rtpPacket(payload);
                DatagramSocket rs = rtpSock;
                InetSocketAddress rem = rtpRemote;
                if (rs != null && rem != null) rs.send(new DatagramPacket(pkt, pkt.length, rem));
            } catch (Throwable e) {
                if (!inCall || rtpSock == null || rtpSock.isClosed()) break;
            }
        }
    }

    private byte[] rtpPacket(byte[] payload) {
        byte[] pkt = new byte[12 + payload.length];
        pkt[0] = (byte) 0x80;
        pkt[1] = 0; // PCMU
        pkt[2] = (byte) (rtpSeq >> 8);
        pkt[3] = (byte) rtpSeq;
        pkt[4] = (byte) (rtpTs >> 24);
        pkt[5] = (byte) (rtpTs >> 16);
        pkt[6] = (byte) (rtpTs >> 8);
        pkt[7] = (byte) rtpTs;
        pkt[8] = (byte) (ssrc >> 24);
        pkt[9] = (byte) (ssrc >> 16);
        pkt[10] = (byte) (ssrc >> 8);
        pkt[11] = (byte) ssrc;
        System.arraycopy(payload, 0, pkt, 12, payload.length);
        rtpSeq = (rtpSeq + 1) & 0xffff;
        rtpTs += 160;
        return pkt;
    }

    // standard G.711 mu-law
    private static final int BIAS = 0x84;

    private static byte ulawEncode(short pcm) {
        int sample = pcm;
        int sign = (sample >> 8) & 0x80;
        if (sign != 0) sample = -sample;
        if (sample > 32635) sample = 32635;
        sample += BIAS;
        int exponent = 7;
        for (int expMask = 0x4000; (sample & expMask) == 0 && exponent > 0; exponent--, expMask >>= 1) {
        }
        int mantissa = (sample >> (exponent + 3)) & 0x0F;
        return (byte) ~(sign | (exponent << 4) | mantissa);
    }

    private static short ulawDecode(int ulawByte) {
        ulawByte = ~ulawByte & 0xff;
        int sign = ulawByte & 0x80;
        int exponent = (ulawByte >> 4) & 0x07;
        int mantissa = ulawByte & 0x0F;
        int sample = ((mantissa << 3) + BIAS) << exponent;
        sample -= BIAS;
        return (short) (sign != 0 ? -sample : sample);
    }
}
