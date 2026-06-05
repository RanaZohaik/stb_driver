import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../views/auth/phone_input_screen.dart';
import '../../views/auth/otp_screen.dart';
import '../../views/onboarding/profile_upload_screen.dart';
import '../../views/onboarding/vehicle_registration_screen.dart';
import '../../views/onboarding/kyc_status_screen.dart';
import '../../views/dashboard/dashboard_screen.dart';
import '../../views/live_ride/active_ride_screen.dart';
import '../../views/earnings/earnings_dashboard.dart';
import '../../views/earnings/request_payout_screen.dart';
import '../../views/profile/driver_profile_screen.dart';
import '../../controllers/profile_controller.dart';
import '../../models/kyc_model.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final location = state.matchedLocation;
      final kycStatus = ref.read(profileProvider).kycStatus;
      final isKycApproved =
          kycStatus == KycStatus.verified ||
          kycStatus == KycStatus.manuallyApproved;

      final protectedPaths = <String>[
        '/dashboard',
        '/profile',
        '/active-ride',
        '/earnings',
        '/wallet',
      ];

      final isProtected = protectedPaths.any(
        (path) => location == path || location.startsWith('$path/'),
      );

      if (isProtected && !isKycApproved) {
        return '/kyc-status';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const PhoneInputScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) {
          final phone = state.extra as String? ?? '';
          return OtpScreen(phoneNumber: phone);
        },
      ),
      GoRoute(
        path: '/profile-upload',
        builder: (context, state) => const ProfileUploadScreen(),
      ),
      GoRoute(
        path: '/vehicle-registration',
        builder: (context, state) => const VehicleRegistrationScreen(),
      ),
      GoRoute(
        path: '/kyc-status',
        builder: (context, state) => const KycStatusScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const DriverProfileScreen(),
      ),
      GoRoute(
        path: '/active-ride/:id',
        builder: (context, state) {
          final rideId = state.pathParameters['id'] ?? '';
          return ActiveRideScreen(rideId: rideId);
        },
      ),
      GoRoute(
        path: '/earnings',
        builder: (context, state) => const EarningsDashboard(),
      ),
      GoRoute(
        path: '/wallet',
        builder: (context, state) => const RequestPayoutScreen(),
      ),
    ],
  );
});
