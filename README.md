<<<<<<< HEAD
# stb_driver

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Driver app capabilities

The driver app is set up to support the main operational flows that matter for dispatch and review:

- Driver matching & dispatch: online/offline status, ride assignment visibility, and active-ride navigation.
- Real-time communication: socket-based live ride updates and location streaming are wired through the driver services.
- Notifications: the app path includes earnings, wallet, and KYC status updates for driver-facing communication.
- Admin review: KYC approval is handled by the admin team and surfaced in the profile/dashboard flow instead of auto-approving in-app.

## Project Structure & Backend Integration

- **Architecture:** MVC-style folders under `lib/`:
	- `controllers/` — state & business logic (Riverpod notifiers)
	- `models/` — data models and (de)serialization
	- `views/` — UI screens and widgets
	- `core/` — theme, routing, storage, networking and services

- **Screens / Routes (GoRouter):**
	- `/login` → `lib/views/auth/phone_input_screen.dart`
	- `/otp` → `lib/views/auth/otp_screen.dart`
	- `/profile-upload` → `lib/views/onboarding/profile_upload_screen.dart`
	- `/vehicle-registration` → `lib/views/onboarding/vehicle_registration_screen.dart`
	- `/kyc-status` → `lib/views/onboarding/kyc_status_screen.dart`
	- `/dashboard` → `lib/views/dashboard/dashboard_screen.dart`
	- `/active-ride/:id` → `lib/views/live_ride/active_ride_screen.dart`
	- `/earnings` → `lib/views/earnings/earnings_dashboard.dart`
	- `/wallet` → `lib/views/earnings/request_payout_screen.dart`

- **Backend readiness:**
	- Network client implemented: `lib/core/network/dio_client.dart` with `ApiEndpoints` in `lib/core/network/api_endpoints.dart`.
	- Socket client implemented: `lib/core/services/socket_service.dart`.
	- Replace mocks in `controllers/*` where indicated to use real endpoints (comments are present).
	- Configure server URLs in `lib/core/constants/app_constants.dart` (`baseUrl`, `socketUrl`).

## How to run

Install dependencies and run on your target device/emulator:

```bash
flutter pub get
flutter run
```

If you want, I can now:
- Replace mock calls with real API calls using your backend URL and example responses,
- Add environment config for different backends, or
- Run the app locally and verify screens on an emulator.
=======
# stb_driver
>>>>>>> 4bd92932b908890037fc2ce0bb83c630924d41f4
