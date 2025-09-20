## 🎵 Music Reels – Flutter App

Scroll. Listen. Share. Party. A modern Flutter app that lets users swipe through music reels, like/comment/share, and sync playback with friends in a live “Party Mode”. Built with clean architecture, dark mode, and thoughtful UX. 

### Badges

[![CI](https://github.com/OWNER/REPO/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/OWNER/REPO/actions/workflows/flutter-ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-stable-blue)](https://flutter.dev)
[![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-lightgrey)](#)

---

### ✨ Features
- **Reels feed**: Vertical, TikTok/IG-style feed with auto-play videos and lazy loading
- **Engagement**: Like ❤️, bookmark 🔖, and share 🔗 reels
- **YouTube discovery**: Fetch trending and related music videos via YouTube Data API v3
- **Party Mode**: Create or join parties to listen together in sync 🥳
  - Join by code or scan a QR code 📷
  - Live party stream with members and chat stubs
  - Playback status broadcasting (play/pause/position/volume) via service stream
- **Dark/Light themes**: System-aware, accessible typography and colors 🌙☀️
- **Responsive UI**: Designed for phones; adaptive layouts and safe-area handling

---

### 🧱 Tech Stack
- **Flutter** (Material 3)
- **State**: `setState` + lightweight service streams (`StreamController`)
- **Navigation**: `MaterialApp` routes (entry via `WelcomeScreen` → `MainNavigationScreen`)
- **Media**: `video_player`
- **YouTube**: `http` + YouTube Data API v3 (`youtube_player_iframe` listed, not yet wired in feed)
- **Party/Realtime (local prototype)**: Custom `PartyService` with broadcast streams
- **Utilities**: `provider`, `shared_preferences`, `share_plus`, `cached_network_image`, `mobile_scanner`, `qr_flutter`, `flutter_volume_controller`, `go_router` (declared), `logger`

---

### 📁 Project Structure
```text
lib/
  main.dart                        # App entry, theme, routes
  constants/
    app_constants.dart             # Sizing, typography, durations, genres, URLs
    youtube_config.dart            # YouTube API key (prototype)
  models/
    reel.dart                      # Reel entity
    party.dart                     # Party, PartyMember, ChatMessage, enums
  services/
    reel_service.dart              # Local reels + YouTube search/related mapping
    youtube_service.dart           # YouTube API v3 calls
    party_service.dart             # Party lifecycle + streams + chat stubs
  ui/
    theme/app_theme.dart           # Light/Dark themes with Apple-like typography
    screens/                       # Reels, Party, Onboarding, Search, Library, Profile
      reels_feed_screen.dart       # Vertical page view, auto-play, infinite load
      party_screen.dart            # Join/Create party, QR scan, lobby routing
      ...                          # welcome, main_navigation, etc.
    widgets/                       # Reusable UI (e.g., ReelItem)
```

---

### 🚀 Getting Started

#### Prerequisites
- Flutter (stable channel)
- Dart SDK `^3.8.1` (from `pubspec.yaml`)
- A YouTube Data API v3 key

#### Setup
1) Clone and fetch packages
```bash
git clone <your-repo>
cd social_music_reel_app
flutter pub get
```

2) Add your YouTube API key
```dart
// lib/constants/youtube_config.dart
class YoutubeConfig {
  static const String apiKey = 'YOUR_API_KEY_HERE';
}
```

3) Platform permissions
- Android:
  - Ensure Camera permission for QR scanning is declared in `android/app/src/main/AndroidManifest.xml`:
    ```xml
    <uses-permission android:name="android.permission.CAMERA" />
    <uses-permission android:name="android.permission.INTERNET" />
    ```
- iOS:
  - Add the following to `ios/Runner/Info.plist` for camera access:
    ```xml
    <key>NSCameraUsageDescription</key>
    <string>Camera access is required to scan party QR codes.</string>
    ```
  - Networking uses HTTPS; ATS exceptions not required for the default endpoints.
- Web:
  - Use HTTPS when testing camera (browsers require secure context for `getUserMedia`).

4) Run
```bash
flutter run -d android    # or ios / macos / windows / chrome
```

---

### 📸 Screenshots & 🎬 Demo

Add your assets under `docs/` and update the paths below.

| Home | Reels | Party |
|------|-------|-------|
| ![Home](docs/screenshots/home.png) | ![Reels](docs/screenshots/reels.png) | ![Party](docs/screenshots/party.png) |

Demo GIF:

![Demo](docs/demo.gif)

---

### 🖱️ How to Use
- On launch you’ll see onboarding (`WelcomeScreen`) → continue to the main tabs.
- Open the **Reels** tab:
  - Swipe up/down to browse reels
  - Tap like/bookmark/share controls on each reel
  - As you near the end, more reels are fetched automatically
- Open the **Party** tab:
  - Enter a party code and tap Join, or tap Scan QR to scan
  - Tap Create Party to host; share the code with friends
  - In the lobby, you’ll see members, status, and actions

Tip: For demo, joining with code `ABC123` returns a mocked party instance.

---

### 🧩 Key Modules & Flows
- **Reels feed (`ReelsFeedScreen`)**
  - Preloads local dummy reels (`ReelService.getReels()`)
  - Fetches YouTube results and prepends them (`getYoutubeReels`)
  - Lazy-loads more items when scrolling near the end; prefers related if a YouTube item is active (`getRelatedReels`)
  - Manages a `VideoPlayerController` per non-YouTube reel and auto-pauses offscreen videos

- **YouTube integration (`YoutubeService`)**
  - Implements `search` and `search related` endpoints
  - Maps items to minimal fields: `videoId`, `title`, `channelTitle`, `thumbnail`
  - `ReelService` wraps this into `Reel` models, storing `youtubeVideoId`

- **Party system (`PartyService`)**
  - Local-prototype service using `StreamController` for party and chat streams
  - `createParty`, `joinParty`, `updatePlaybackStatus`, `sendChatMessage`
  - Generates human-friendly codes and pushes updates to listeners

---

### 🛡️ Security & Privacy
- The YouTube API key is stored in-source for prototype convenience. For production:
  - Store keys outside the repo (CI secrets, remote config, or platform keychain)
  - Consider proxied server-side requests to shield API keys
- Review data collection and privacy policies before release. Update `terms` and `privacy` URLs in `AppConstants`.

---

### ⚠️ Known Limitations (Prototype)
- YouTube items do not provide a direct MP4 URL; they are represented with thumbnails and metadata. The feed initializes video controllers only for direct video URLs. To play YouTube content inline, integrate `youtube_player_iframe` (or WebView) in `ReelItem` when `youtubeVideoId != null`.
- Auth packages are declared (`firebase_auth`, `google_sign_in`) but not yet wired into the onboarding flow.
- Realtime sync is simulated locally; replace `PartyService` with WebSockets/Firebase for multi-device sync.

---

### 🧪 Testing
```bash
flutter test
```

Suggested areas to cover:
- Reel item interactions (like/bookmark/share)
- Lazy loading behavior when scrolling
- Party lifecycle: create/join/update/leave
- YouTube API result mapping/resilience on errors

---

### 🗺️ Roadmap
- Integrate real auth and user profiles (wire `firebase_auth` and `google_sign_in`)
- Replace local party streams with WebSocket/Firebase realtime + RLS policies
- Inline YouTube playback with `youtube_player_iframe` in `ReelItem`
- Offline caching and prefetch
- Widget/integration tests for critical flows

---

### 🤝 Contributing
PRs are welcome! Please open an issue to discuss significant changes. Keep code readable, typed, and follow the existing style.

---

### 📄 License
This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.

