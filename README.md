# VideoEditAI - Flutter Starter (Auto-Subtitles + Auth + AI Assistant)

This is a ready-to-paste Flutter project scaffold. It contains the core files and placeholders for:
- Video picking & preview
- Whisper/OpenAI transcription integration (placeholder)
- SRT generator (simple heuristic)
- FFmpeg-based subtitle burn (ffmpeg_kit)
- Firebase Authentication (Google + Phone OTP)
- AI Assistant & Text→Image (OpenAI placeholders)

**Important:** This scaffold is a developer starting point. You MUST:
1. Add your Firebase config files (`google-services.json` for Android, `GoogleService-Info.plist` for iOS).
2. Add your API keys on a secure backend or in environment vars (do NOT hardcode in app).
3. Install Flutter & required SDKs. (https://flutter.dev/docs/get-started/install)

## Quick local run (dev)
1. Place this folder in your computer.
2. In terminal: `flutter pub get`
3. Connect an Android device or start an emulator.
4. `flutter run`

## Publish to Google Play (free/publish steps)
1. Create a Google Play Developer account (one-time fee).
2. Follow Flutter's Android release guide to build an `apk` or `aab`.
3. Upload to Play Console, fill store listing, content rating, privacy policy.
4. For small-team testing, use Firebase App Distribution or internal testing track.

## Quick hosting for backend (free tiers)
- Use Firebase Functions / Firebase Hosting for backend proxy to protect API keys.
- Alternatively: Render / Vercel / Railway free tiers for a small proxy.

## Security checklist (must implement before public release)
- Never ship API keys in client build. Use a backend/proxy with rate limits and key rotation.
- Use Firebase App Check to limit unauthorized clients.
- Enable Firebase Authentication restrictions and monitor auth logs.
- Validate and sanitize all inputs on the server before forwarding to APIs.
- Use HTTPS everywhere and set appropriate CORS on backend.
- Obfuscate Android release (`--obfuscate`) and enable ProGuard/R8 for additional deterrence.
- Use certificate pinning in the app for critical requests (advanced).
- Keep dependencies up to date; monitor for security advisories.

## Suggested stylish app names (pick one)
- ClipForge
- SublyAI
- VibeCut
- EchoCaption
- MojoText
- FrameSpeak

## Notes
- This scaffold is free to use and modify. Read licenses for FFmpeg and other libraries.
