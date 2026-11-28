# ✍️ Confect — Modern Blogging & Community Mobile App

**Confect** is a feature-rich, high-performance blogging and community reading application built using **Flutter**. Designed with an immersive, distraction-free dark aesthetic, it features clean typography, fluid transitions, and a modular **Feature-First Clean Architecture**.

---

## 📱 Features

- **🎨 Modern Dark Aesthetic**: Custom-crafted dark theme (`#080808`) with vivid yellow (`#FFE600`) and green accents, paired with a custom-painted Confect brand logo.
- **🌙 Global Night Light / Reading Mode**: Centralized warm reading tint applied globally across all screens via `MaterialApp.builder`.
- **🔐 Onboarding & Auth Flow**:
  - Interactive onboarding and multi-step sign-up.
  - Multi-select topic onboarding chips that dynamically populate home feed filters.
  - Seamless password recovery with verification code and auto-session restoration.
  - Pre-seeded permanent developer account (`azlan@confect.com` / `123456`).
- **📰 Feed & Reading Experience**:
  - Continuous article list with reading-time indicators and dynamic category chips.
  - Working bookmark and like toggles.
  - Dedicated Saved Articles tab.
- **💬 Rich Nested Comments & Discussions**:
  - Modal bottom sheet with background blur.
  - Inline nested reply threads ("See All Reply" / "Hide Reply") with vertical branch lines.
  - Real-time `@mention` autocomplete popup.
  - 3-dot action sheet for reporting and blocking.
- **👤 Profile & Content Management**:
  - Dynamic user profile header with user initials avatar.
  - Swipe-to-delete authored posts with a 3-second floating **UNDO** banner.
  - Sign-out action with route stack cleanup and floating confirmation.
- **🔔 Unified Floating Notifications**: Custom dark pill toast banners (`AppFloatingNotification`) replacing standard snackbars across all screens.

---

## 🏗️ Architecture & Tech Stack

- **Framework**: [Flutter](https://flutter.dev) (Dart 3.x)
- **Architecture Pattern**: Feature-First Clean Architecture (`lib/core/` and `lib/feature/<feature_name>/`)
- **State & Data Strategy**: Reactive local in-memory repositories with `ValueNotifier` (zero third-party backend bloat)
- **Code Quality**: 100% clean `flutter analyze` with 0 warnings.

---

## 📂 Project Structure

```text
lib/
├── core/
│   ├── models/            # Shared entities (ArticleModel, etc.)
│   ├── theme/             # AppColors, AppTheme, AppDisplaySettings
│   └── widgets/           # Centralized components (AppFloatingNotification, ConfectLogo, etc.)
└── feature/
    ├── auth/              # Sign-up, login, verification, and password reset
    ├── blog/              # Article detail view and bottom interaction bar
    ├── comments/          # Bottom sheet comments, replies, and mentions
    ├── home/              # Main feed, category pills, and navigation
    ├── onboarding/        # Splash screen and welcome onboarding
    ├── profile/           # User profile, authored posts, and sign-out
    ├── subscription/      # Premium membership showcase
    └── topic_selection/   # Category preference selection
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (`>= 3.0.0`)
- Android Studio / VS Code

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
   ```
2. Navigate to the project directory:
   ```bash
   cd YOUR_REPO_NAME
   ```
3. Fetch dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

### 🔑 Demo Account
- **Email:** `azlan@confect.com`
- **Password:** `123456`
