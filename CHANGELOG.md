# Park Keys changelog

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
