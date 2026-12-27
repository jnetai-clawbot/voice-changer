# Voice Changer

Standalone Android voice changer built from the voice-changer code in
SUPERMATRIX v5 (`SUPΞRMATRIX-v5.apk`, Sudos-Mod).

Features:
- 33 voices from Super Matrix (Anonymous is the default), all 11 effects
- Voice changer ON/OFF toggle (ON by default) applied to everything:
  live monitor, clip recording, device-audio capture and SIP calls
- Live microphone voice changer with speaker monitor
- Record voice-changed clips to Music/VoiceChanger and play/share/delete them
- Device audio capture (Android 10+ playback capture) as an input source
- Dialer with SIM, WhatsApp, Telegram and SIP VoIP channels
- Contacts picker button, Redial + auto-redial toggle with interval/max attempts,
  auto-dial-after-contact-pick toggle
- SIP VoIP setup (username/password/server/port, Register) and outbound SIP calls
  over RTP PCMU with the voice changer applied to the microphone
- Soundboard on the Dialer tab: ▶ play buttons for saved clips; during SIP calls the clip is
  injected into the RTP audio, during SIM calls it plays over speakerphone
- Clip aliases: Rename changes the display name only (filename stays the same)
- Settings screen (gear + Settings tab) incl. call detection, incoming-call soundboard and
  speakerphone options
- About section: Made by J-Net 2026 / jnetai.com, Share link + Check for updates (GitHub release API)
- Clips: recorded raw then processed in one pass using the same ResearchVoiceSession path as the
  Zello preview (20 ms blocks) with the selected voice — saved WAVs carry the chosen effect; live
  monitor and SIP transmit use the same session-based DSP
- minSdk 23 (Android 6+) with API 29+ features (playback capture / scoped storage) isolated
  behind runtime guards; signed with v1+v2+v3 schemes

Note: WhatsApp/Telegram expose no public API to start a voice call directly;
those channels open the chat for the number/username.

Build: GitHub Actions (aapt2 + javac + d8 + apktool, DSP smali from the original
mod; stub class replaced by real DSP smali), signed with the JNet release key.
