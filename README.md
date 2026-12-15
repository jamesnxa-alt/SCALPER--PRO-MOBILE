# SCALPER PRO MOBILE — starter v0.1

This is the first Flutter UI prototype for the planned multi-user MT5 robot platform.

## Included
- Dark mobile dashboard
- Navigation: Overview, My Robots, AI Robot Lab, Settings
- French / English language selector
- Clearly marked demo-only figures; no broker connection and no real orders

## Run
1. Install Flutter SDK and Android Studio on a computer.
2. Extract this folder.
3. Run `flutter pub get`
4. Run `flutter run` with an Android device or emulator connected.

## Important architecture boundary
The Android app does **not** execute MQL5 Expert Advisors itself. Real EA execution requires a separate Windows MT5 terminal (for example on a Windows VPS) or another supported execution host. The next development stages are:
1. Authentication and per-user authorization.
2. Secure backend and encrypted credential handling.
3. MT5 bridge/agent on isolated execution hosts.
4. EA upload validation and controlled deployment.
5. Backtesting/forward-testing pipeline and audit logs.

Do not enter real MT5 passwords into this prototype. It is a UI starter, not a production trading system.
