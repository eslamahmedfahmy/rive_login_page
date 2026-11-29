# Rive Login Page

[![Flutter CI](https://github.com/eslamahmedfahmy/rive_login_page/actions/workflows/flutter.yml/badge.svg)](https://github.com/eslamahmedfahmy/rive_login_page/actions/workflows/flutter.yml)

A Flutter login screen with an animated [Rive](https://rive.app) bear. The bear follows what you do: it watches while you type your email, covers its eyes while you type your password, and reacts when the login works or fails.

| Idle | Typing the password | Login error |
| --- | --- | --- |
| <img src="docs/screenshots/login.png" width="200"> | <img src="docs/screenshots/password-hands-up.png" width="200"> | <img src="docs/screenshots/login-error.png" width="200"> |

_Screenshots are from the web build._

## Features

- Rive state machine animation (`assets/login.riv`) driven by the form
- Email and password fields with a show / hide password toggle
- Success and failure reactions from the bear
- Falls back to the plain form if the animation can't be loaded
- Works on Android, iOS, web, macOS, Windows and Linux

## How it behaves

This is a UI demo. The Login button only checks that both fields are filled: if they are, the bear celebrates and the app opens a placeholder home page after 3 seconds; if not, the bear shows the error reaction. There is no real authentication, and the Register button is not connected yet. Both are meant to be wired to a backend later.

## Tech stack

| Area | Technology |
| --- | --- |
| Framework | Flutter, Dart 3 |
| Animation | `rive` 0.14 (state machine inputs) |
| Other | `appbar_animated` (used by the unfinished register page) |

## Project structure

```
lib/
├── main.dart            # app entry, routes, Rive initialisation
├── login_page.dart      # login form and bear animation
├── register_page.dart   # unfinished register screen
└── home_page.dart       # placeholder home screen
assets/
└── login.riv            # Rive animation file
test/
└── widget_test.dart
```

## Getting started

```bash
git clone https://github.com/eslamahmedfahmy/rive_login_page.git
cd rive_login_page
flutter pub get
flutter run
```

The `rive` package downloads its native library during the first build, so the first build can take a little longer.

## Development

CI runs `flutter analyze`, `flutter test` and a release web build on every pull request and on pushes to `main`. Run the first two locally with:

```bash
flutter analyze
flutter test
```

The widget tests don't load the native Rive library, so they check the form and navigation with the animation falling back to the plain form.

## License

MIT, see [LICENSE](LICENSE).

## Author

**Eslam Fahmy** · [LinkedIn](https://www.linkedin.com/in/eslam-ahmed-fahmy-340220202)
