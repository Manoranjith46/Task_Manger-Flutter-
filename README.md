# Task Manager

A stunning, minimal, and delightful task manager built with Flutter.

---
**About**

Task Manager helps you capture, organize, and focus on what matters.
Fast, calm interface designed for clarity and flow.

**Why You'll Love It**

- Polished UI with smooth animations.
- Cross-platform: mobile, web, desktop.
- Offline-first with local persistence.

**Quick Start**

Prerequisite: Flutter SDK (stable).

Run locally:

```powershell
cd Flutter\Projects\task_manager
flutter pub get
flutter run
```

Build for Windows:

```powershell
flutter build windows --release
```

**Core Features**

- Quick capture with natural input.
- Projects, tags, priorities.
- Subtasks and checklists.
- Calendar and timeline views.

**Design Principles**

- Clarity: reduce noise, highlight action.
- Speed: instant, fluid interactions.
- Consistency: predictable patterns and styles.

**Architecture**

- UI: Flutter widgets, responsive layouts.
- State: pluggable (Provider / Riverpod).
- Storage: Hive/SQLite with optional sync.

**Contributing**

- Fork the repo and open a Pull Request.
- Run `flutter format` and include tests.
- Follow commit message conventions.

Contribution flow:

1. Create an issue.
2. Branch: `feature/your-idea`.
3. Implement, test, and open a PR.

**Testing**

```powershell
flutter test
```

**Troubleshooting**

- If dependencies fail: `flutter pub cache repair`.
- Windows builds require Visual Studio build tools.

**Roadmap**

- Natural language quick capture.
- Two-way calendar sync.
- Shared projects and collaboration.

**License**

MIT — see `LICENSE` for details.

**Acknowledgements**

Built with ❤️ and Flutter. Thanks to the open source community.

**Get Involved**

Have feedback or ideas? Open an issue — contributions welcome.

Ready to build something beautiful? Open `lib/main.dart` and explore.