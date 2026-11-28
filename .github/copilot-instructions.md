# Confect Flutter App — Project Architecture & Coding Instructions

You are an expert Flutter engineer helping build "Confect", a modern reading and blogging platform with clean UI and zero backend dependencies. Follow these strict architectural, styling, and coding rules at all times.

---

## 1. Core Principles & Constraints
- **NO Real Database:** The app is 100% UI and static mock-data driven.
- **Future-Proof Repositories:** All mock data must live in `feature/<name>/data/` inside static Mock Repositories. Methods must simulate network latency using `await Future.delayed(const Duration(milliseconds: 400))` and return `Future<T>` or `Stream<T>` so they can be replaced by real APIs later without touching the UI.
- **Feature-First Clean Architecture:**
  - `core/`: Shared widgets, theme, colors, and global constants only.
  - `feature/<name>/domain/`: Immutable Dart data models with `fromJson` and `toJson`.
  - `feature/<name>/data/`: Mock repositories with static dummy lists.
  - `feature/<name>/presentation/`: Screen-level pages.
  - `feature/<name>/widget/`: Sub-widgets used exclusively by that feature.
- **Clean `main.dart`:** `main.dart` must ONLY configure `runApp`, `MaterialApp`, themes, and route navigation. Never place UI screens or business logic in `main.dart`.

---

## 2. Design System & Theme Rules
- **Color Palette (`lib/core/theme/app_colors.dart`):**
  - Brand Primary Purple: `Color(0xFF9D65FF)`
  - Accent Yellow: `Color(0xFFFFE600)` (Used for selected topic chips)
  - Dark Background: `Color(0xFF121212)`
  - Dark Surface / Cards: `Color(0xFF1E1E1E)` or `Color(0xFF18181A)`
  - Text Primary Light: `Color(0xFFFFFFFF)`
  - Text Secondary Muted: `Color(0xFF9E9E9E)`
  - Read Time Green: `Color(0xFF22C55E)`
  - Danger / Report Red: `Color(0xFFEF4444)`
  - Social Buttons: Apple `Color(0xFF111111)`, Google `Color(0xFF2D60A3)`, Email `Color(0xFFE53935)`
- **Theme Modes:**
  - **Light Theme:** Onboarding, Auth flows (Login, OTP, Reset Password), Profile Setup, Subscriptions.
  - **Dark Theme:** Main app (Home Feed, Blog Details, Comments Sheet, Profile).

---

## 3. Strict Coding Conventions
- **Imports:** Always use absolute package imports (e.g. `package:confect_app/core/...`). Never use relative imports with `../../`.
- **File Length Limit:** Keep all files under 150 lines. If a `build()` method gets cluttered, extract private helper widgets or separate widget files into `widget/`.
- **Naming Conventions:**
  - Files and folders: `snake_case` (e.g. `mock_feed_repository.dart`)
  - Classes and widgets: `PascalCase` (e.g. `FeedArticleCard`)
  - Variables and methods: `camelCase` (e.g. `isBookmarked`, `toggleBookmark()`)
- **Action Sheets & Modals:**
  - Blog Post 3-dot Menu: Opens an iOS-style dark bottom sheet with Display Settings, Follow This Author, Block Author, and Report This Blog.
  - Display Settings: Houses a brightness slider and a "Night Light" switch toggle.
  - Comment 3-dot Menu: Action sheet with Report This Comment, Block User, and Dismiss.

---

## 4. Execution Workflow for New Features
Whenever I ask you to build or refactor a screen:
1. **Step 1 (Plan):** Propose the exact file paths to create/modify under `domain/`, `data/`, `widget/`, and `presentation/` before writing code.
2. **Step 2 (Domain & Data):** Write the data model and mock repository first.
3. **Step 3 (Widgets & Screen):** Implement modular sub-widgets, then assemble the screen in `presentation/`.