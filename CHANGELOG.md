# Park Keys changelog

## v7.4
- New Android app icon: the green tricycle badge (from `frontend/assets/logo.webp`).
  - Added: `frontend/assets/icon/app_icon.png`, `frontend/assets/icon/app_icon_fg.png`, `frontend/flutter_launcher_icons.yaml`
  - Changed: `.github/workflows/build-apk.yml` (new "Make the app icon" step)
  - To use a sharper logo later: replace `app_icon.png` with a 1024x1024 PNG and push.

## v7.3
- API accepts the `ngrok-skip-browser-warning` header (CORS) and the app sends it, so a fixed ngrok link works for the web admin too.
  - Changed: `server/lib/app.dart`, `frontend/lib/api.dart`

## v7.2
**Added: Forgot password (Gmail code)**
- After 2 wrong passwords the login screen shows "Forgot password?".
- Enter username or Gmail -> 6-digit code by email -> choose a new password.
- Changed files:
  - `server/lib/app.dart`  (new routes `/auth/forgot`, `/auth/forgot/reset`)
  - `server/lib/mailer.dart`  (reset email wording)
  - `frontend/lib/api.dart`  (forgot / resetPassword calls)
  - `frontend/lib/screens/auth_screen.dart`  (hint bar + reset screen)
  - `README.md`  (one line about it)

**Added: Android APK build**
- New `.github/workflows/build-apk.yml` (GitHub Actions -> Run workflow -> download `park-keys-apk`).

## v7.1
- Starting point (new "Pila" design, live updates, admin delete, driver approval).
