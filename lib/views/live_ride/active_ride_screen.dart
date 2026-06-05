import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_palette.dart';
import '../../controllers/ride_controller.dart';
import '../../models/ride_model.dart';
import '../widgets/primary_button.dart';
import '../widgets/glass_card.dart';

class ActiveRideScreen extends ConsumerWidget {
  final String rideId;
  const ActiveRideScreen({super.key, required this.rideId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeRide = ref.watch(activeRideProvider);
    final palette = context.palette;

    if (activeRide == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Active Ride')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Ride not found or completed.'),
              const SizedBox(height: 16),
              PrimaryButton(
                text: 'Back to Dashboard',
                onPressed: () => context.go('/dashboard'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Ride: ${activeRide.status.value}'),
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dashboard'),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Map Background Placeholder
          Container(
            color: palette.surfaceAlt,
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: Icon(
                Icons.map_outlined,
                size: 120,
                color: palette.muted.withValues(alpha: 0.2),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GlassCard(
                    isDark: palette.isDark,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildInfoRow(
                          title: 'Pickup',
                          address: activeRide.pickupLocation.address,
                          icon: Icons.my_location_rounded,
                          palette: palette,
                          onNavigate: () => _launchNavigation(
                            activeRide.pickupLocation.lat,
                            activeRide.pickupLocation.lng,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 16.0,
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              height: 30,
                              width: 2,
                              color: palette.border,
                            ),
                          ),
                        ),
                        _buildInfoRow(
                          title: 'Dropoff',
                          address: activeRide.dropLocation.address,
                          icon: Icons.location_on_rounded,
                          palette: palette,
                          onNavigate: () => _launchNavigation(
                            activeRide.dropLocation.lat,
                            activeRide.dropLocation.lng,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildActionButtons(context, ref, activeRide, palette),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required String title,
    required String address,
    required IconData icon,
    required AppPalette palette,
    required VoidCallback onNavigate,
  }) {
    return Row(
      children: [
        Icon(icon, color: palette.primary, size: 28),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: palette.muted,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                address,
                style: TextStyle(
                  color: palette.text,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          icon: Icon(Icons.navigation_rounded, color: palette.primary),
          onPressed: onNavigate,
          tooltip: 'Navigate',
        ),
      ],
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    WidgetRef ref,
    Ride ride,
    AppPalette palette,
  ) {
    switch (ride.status) {
      case RideStatus.assigned:
        return PrimaryButton(
          text: 'Arrived at Pickup',
          icon: Icons.check_circle_outline_rounded,
          onPressed: () {
            ref
                .read(activeRideProvider.notifier)
                .updateRideStatus(RideStatus.arrived);
          },
        );
      case RideStatus.arrived:
        return PrimaryButton(
          text: 'Start Ride',
          icon: Icons.play_arrow_rounded,
          onPressed: () {
            ref
                .read(activeRideProvider.notifier)
                .updateRideStatus(RideStatus.started);
          },
        );
      case RideStatus.started:
        return PrimaryButton(
          text: 'Complete Ride',
          icon: Icons.flag_rounded,
          onPressed: () {
            ref
                .read(activeRideProvider.notifier)
                .updateRideStatus(RideStatus.completed);
          },
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Future<void> _launchNavigation(double lat, double lng) async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng',
    );
    if (!await launchUrl(url)) {
      debugPrint('Could not launch $url');
    }
  }
}
