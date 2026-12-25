<div align="center">

# Adeeb Tech Lab

### Digital Tech Expert Software House

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=white)
![Riverpod](https://img.shields.io/badge/Riverpod-2.x-191A2B?style=for-the-badge&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)
![Version](https://img.shields.io/badge/Version-1.9.0-orange?style=for-the-badge)

---

A comprehensive **tech education platform** providing access to 36+ YouTube-based courses covering Photoshop, AutoCAD, Flutter, Kali Linux, Arduino, MS Office and more. Built with **Clean Architecture** and **Feature-based** modular design.

[![Watch Demo](https://img.shields.io/badge/Watch_Demo-YouTube-red?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@adeebtechnologylab)

</div>

---

## Features

### Core Features
- **36+ Tech Courses** — Photoshop, Illustrator, AutoCAD, Flutter, Arduino, Kali Linux, MS Office & more
- **YouTube Integration** — Real-time course streaming via YouTube Data API v3
- **Offline Downloads** — Download videos for offline viewing with progress tracking
- **Coach Booking** — Book life coaches, breakup coaches, parenting coaches via Firestore
- **In-App WebView** — Browse external portals without leaving the app
- **Team Directory** — View 19+ team members across 9 departments

### Authentication & User Management
- Firebase Auth (Email/Password + Google Sign-In)
- User profile with Firestore sync
- Role-based access control
- Settings with notification preferences

### UI/UX
- **Glassmorphism Design** — Modern glass-effect UI throughout
- **Custom Theme** — Dark/Light mode with orange accent (#FF8E01)
- **Animations** — Lottie animations, custom transitions, typing effects
- **Responsive Layout** — Optimized for all screen sizes
- **Shimmer Loading** — Skeleton screens for better UX

---

## Tech Stack

| Layer | Technology |
|-------|------------|
| **Framework** | Flutter 3.x / Dart 3.12 |
| **State Management** | Riverpod 2.x |
| **Navigation** | GoRouter 14.x |
| **Backend** | Firebase (Auth, Firestore, Remote Config) |
| **Networking** | Dio 5.x with retry interceptor |
| **Video Player** | youtube_player_iframe |
| **Downloads** | youtube_explode_dart + Dio |
| **Local Storage** | Hive Flutter |
| **Design** | Glassmorphism + Material 3 |
| **Fonts** | Inter + Orbitron |

---

## Architecture

```
lib/
├── core/
│   ├── constants/        # App-wide constants & colors
│   ├── providers/        # Riverpod state providers
│   ├── router/           # GoRouter navigation
│   ├── services/         # API, Auth, Download services
│   ├── theme/            # Dark/Light theme
│   ├── utils/            # Extensions & helpers
│   └── widgets/          # Reusable UI components
└── features/
    ├── splash/           # Animated splash screen
    ├── home/             # Dashboard & course grid
    ├── auth/             # Login, Settings, Profile
    ├── video_player/     # YouTube & local playback
    ├── downloads/        # Offline video manager
    ├── search/           # YouTube search with debounce
    ├── portals/          # External website portals
    ├── about/            # Company info & stats
    ├── team/             # Team members directory
    ├── coaches/          # Coach booking system
    └── webview/          # In-app browser
```

---

## Screenshots

<div align="center">

| Splash | Home | Courses | Video Player |
|--------|------|---------|--------------|
| ![Splash](assets/slider_Images/ss.jpg) | ![Home](assets/slider_Images/sss.jpg) | ![Courses](assets/slider_Images/ssss.png) | ![Player](assets/slider_Images/sssss.jpg) |

</div>

---

## Getting Started

### Prerequisites
- Flutter SDK 3.x
- Dart SDK 3.12+
- Firebase project setup
- YouTube Data API v3 key

### Installation

```bash
# Clone the repository
git clone https://github.com/raomehtabahmed/Adeeb-Technology-Lab-Flutter-App-.git

# Navigate to project
cd Adeeb-Technology-Lab-Flutter-App-

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Firebase Setup
1. Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Enable Authentication (Email/Password + Google Sign-In)
3. Create Firestore database
4. Add `google-services.json` to `android/app/`
5. Add `GoogleService-Info.plist` to `ios/Runner/`

---

## Course Categories

| Category | Courses |
|----------|---------|
| **Graphic Design** | Photoshop, Illustrator, CorelDraw |
| **Video Editing** | Premiere Pro, After Effects |
| **CAD** | AutoCAD, Chief Architect |
| **Office Suite** | Excel, Word, PowerPoint, Publisher |
| **Programming** | Flutter, Arduino, Kali Linux |
| **Communication** | Gmail, WhatsApp, Facebook |

---

## Package Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter_riverpod | ^2.5.0 | State Management |
| go_router | ^14.0.0 | Navigation |
| dio | ^5.4.0 | HTTP Client |
| firebase_core | ^3.0.0 | Firebase Init |
| firebase_auth | ^5.0.0 | Authentication |
| cloud_firestore | ^5.0.0 | Database |
| google_sign_in | ^6.2.0 | Google OAuth |
| youtube_player_iframe | ^6.0.2 | YouTube Player |
| youtube_explode_dart | ^2.2.0 | Video Downloads |
| hive_flutter | ^1.1.0 | Local Storage |
| shimmer | ^3.0.0 | Loading Effects |
| lottie | ^3.1.0 | Animations |
| cached_network_image | ^3.3.0 | Image Caching |
| google_fonts | ^6.2.0 | Custom Fonts |
| webview_flutter | ^4.0.0 | In-App Browser |

---

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## Author

**Salman Adeeb Yasin** — CEO & Founder

[![GitHub](https://img.shields.io/badge/GitHub-raomehtabahmed-181717?style=for-the-badge&logo=github)](https://github.com/raomehtabahmed)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin)](https://linkedin.com)
[![YouTube](https://img.shields.io/badge/YouTube-Subscribe-FF0000?style=for-the-badge&logo=youtube)](https://www.youtube.com/@adeebtechnologylab)

---

## Acknowledgments

- [Adeeb Technology Lab](https://www.youtube.com/@adeebtechnologylab) — Digital Tech Expert Software House
- Islamabad & Bahawalpur, Pakistan
- 8.3K+ Students | 36 Courses | 1.5K+ Videos | 18 Team Members

---

<div align="center">

**Made with Flutter by Adeeb Tech Lab**

![Visitors](https://api.visitorbadge.io/api/visitors?path=raomehtabahmed%2FAdeeb-Technology-Lab-Flutter-App-&countColor=%2337d67a&style=for-the-badge)

</div>
