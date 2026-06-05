import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../widgets/glass_card.dart';
import '../widgets/primary_button.dart';
import '../../core/theme/app_palette.dart';
import '../../controllers/duty_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../controllers/ride_controller.dart';
import '../../models/kyc_model.dart';
import '../../models/ride_model.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driverStatus = ref.watch(dutyProvider);
    final activeRide = ref.watch(activeRideProvider);
    final profileState = ref.watch(profileProvider);
    final isOnline = driverStatus == DriverStatus.online;
    final palette = context.palette;
    final isKycApproved =
        profileState.kycStatus == KycStatus.verified ||
        profileState.kycStatus == KycStatus.manuallyApproved;
    final liveRideLabel = activeRide?.status.value ?? 'No active ride';
    final driverName = profileState.profile?.name ?? 'Driver';
    final kycLabel = profileState.kycStatus.label;
    final hasLiveRide =
        activeRide != null && activeRide.status != RideStatus.requested;

    ref.listen<Ride?>(activeRideProvider, (previous, next) {
      if (next != null &&
          next.status == RideStatus.requested &&
          previous?.id != next.id) {
        _showRideRequestOverlay(context, ref, next, palette);
      } else if (next != null &&
          next.status != RideStatus.requested &&
          next.status != RideStatus.completed &&
          next.status != RideStatus.cancelled) {
        // Active ride in progress
      }
    });

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 600;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Driver Dashboard'),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    Text(
                      isOnline ? 'ONLINE' : 'OFFLINE',
                      style: TextStyle(
                        color: isOnline ? palette.success : palette.muted,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Switch(
                      value: isOnline,
                      onChanged: isKycApproved
                          ? (_) {
                              ref.read(dutyProvider.notifier).toggleDuty();
                            }
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
          drawer: Drawer(
            child: Container(
              color: palette.bg,
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [palette.primary, palette.primary.withValues(alpha: 0.8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.white24,
                          child: Icon(Icons.person_rounded, color: Colors.white, size: 28),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          driverName,
                          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          isOnline ? 'Online • Ready for nearby rides' : 'Offline • Paused for dispatch',
                          style: const TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildDrawerItem(palette, Icons.dashboard_rounded, 'Dashboard', () => Navigator.pop(context)),
                  _buildDrawerItem(palette, Icons.person_rounded, 'Profile', () {
                    Navigator.pop(context);
                    context.push('/profile');
                  }),
                  _buildDrawerItem(palette, Icons.attach_money, 'Earnings', () {
                    Navigator.pop(context);
                    context.push('/earnings');
                  }),
                  _buildDrawerItem(palette, Icons.account_balance_wallet, 'Wallet', () {
                    Navigator.pop(context);
                    context.push('/wallet');
                  }),
                  _buildDrawerItem(palette, Icons.support_agent_rounded, 'Support', () => Navigator.pop(context)),
                ],
              ),
            ),
          ),
          body: Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [palette.surfaceAlt, palette.bg],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _MapGridPainter(color: palette.primary.withValues(alpha: 0.08)),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: palette.surface.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: palette.border.withValues(alpha: 0.35)),
                              boxShadow: [BoxShadow(color: palette.shadow, blurRadius: 20, offset: const Offset(0, 12))],
                            ),
                            child: Column(
                              children: [
                                Icon(Icons.map_rounded, size: 56, color: palette.primary),
                                const SizedBox(height: 10),
                                Text('Nearby rides within 60 km', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 6),
                                Text('Live geo-matching, dispatch readiness, and driver availability are shown here.', style: TextStyle(color: palette.textSecond, fontSize: 12), textAlign: TextAlign.center),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(isCompact ? 12.0 : 16.0),
                      child: GlassCard(
                        isDark: palette.isDark,
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome back, $driverName',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(fontSize: isCompact ? 18 : 24),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Live status is driven by your ride socket and KYC record.',
                              style: TextStyle(color: palette.textSecond),
                            ),
                            const SizedBox(height: 12),
                            if (!isKycApproved)
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: palette.warning.withValues(alpha: 0.10),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: palette.warning.withValues(alpha: 0.25)),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.lock_rounded, color: palette.warning, size: 18),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Driver actions are locked until admin approves your KYC.',
                                        style: TextStyle(color: palette.warning, fontSize: 12, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                _buildMetricChip(
                                  'Status',
                                  isOnline ? 'Online' : 'Offline',
                                  isOnline ? palette.success : palette.muted,
                                  Icons.wifi_tethering_rounded,
                                ),
                                _buildMetricChip(
                                  'Ride',
                                  liveRideLabel,
                                  palette.primary,
                                  Icons.navigation_rounded,
                                ),
                                _buildMetricChip(
                                  'KYC',
                                  kycLabel,
                                  palette.warning,
                                  Icons.verified_user_rounded,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Core capabilities',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _buildCapabilityChip('Geo matching'),
                                _buildCapabilityChip('Real-time dispatch'),
                                _buildCapabilityChip('Live notifications'),
                                _buildCapabilityChip('Admin KYC review'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Container(
                          margin: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: palette.surface,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: palette.shadow,
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(24),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Live Ride Board',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleLarge
                                                ?.copyWith(
                                                  fontSize: isCompact ? 18 : 24,
                                                ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Toggle online/offline to control whether riders can dispatch to you.',
                                            style: TextStyle(
                                              color: palette.textSecond,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isOnline
                                            ? palette.success.withValues(
                                                alpha: 0.12,
                                              )
                                            : palette.muted.withValues(
                                                alpha: 0.12,
                                              ),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: Text(
                                        isOnline
                                            ? 'Receiving requests'
                                            : 'Paused for now',
                                        style: TextStyle(
                                          color: isOnline
                                              ? palette.success
                                              : palette.muted,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(height: 1),
                              Padding(
                                padding: const EdgeInsets.all(24),
                                child: Builder(
                                  builder: (context) {
                                    if (hasLiveRide) {
                                      return PrimaryButton(
                                        text:
                                            'Go to Active Ride: ${activeRide.status.value}',
                                        icon: Icons.navigation_rounded,
                                        onPressed: () => context.push(
                                          '/active-ride/${activeRide.id}',
                                        ),
                                      );
                                    }

                                    if (isOnline) {
                                      return Column(
                                        children: [
                                          const CircularProgressIndicator(),
                                          const SizedBox(height: 16),
                                          Text(
                                            'Waiting for ride requests...',
                                            style: TextStyle(
                                              color: palette.textSecond,
                                            ),
                                          ),
                                        ],
                                      );
                                    }

                                    return Column(
                                      children: [
                                        Icon(
                                          Icons.power_settings_new_rounded,
                                          size: 48,
                                          color: palette.muted,
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          'Go online to receive rides.',
                                          style: TextStyle(
                                            color: palette.textSecond,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMetricChip(
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Flexible(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 140, maxWidth: 180),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withValues(alpha: 0.18)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCapabilityChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937).withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFF1F2937).withValues(alpha: 0.18)),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildDrawerItem(AppPalette palette, IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: palette.primary),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: onTap,
    );
  }

  void _showRideRequestOverlay(
    BuildContext context,
    WidgetRef ref,
    Ride ride,
    AppPalette palette,
  ) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: palette.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'New Ride Request',
                style: Theme.of(ctx).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Pickup: ${ride.pickupLocation.address}',
                style: Theme.of(ctx).textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Dropoff: ${ride.dropLocation.address}',
                style: Theme.of(ctx).textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              Text(
                'Est. Earnings: \$${ride.estimatedFare.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: palette.success,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: palette.error,
                        side: BorderSide(color: palette.error),
                      ),
                      onPressed: () {
                        ref
                            .read(activeRideProvider.notifier)
                            .rejectRide(ride.id);
                        Navigator.pop(ctx);
                      },
                      child: const Text('Reject'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: palette.primary,
                      ),
                      onPressed: () async {
                        final success = await ref
                            .read(activeRideProvider.notifier)
                            .acceptRide(ride.id);
                        if (!ctx.mounted) return;
                        Navigator.pop(ctx);
                        if (success) {
                          if (!context.mounted) return;
                          context.push('/active-ride/${ride.id}');
                        }
                      },
                      child: const Text('Accept'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MapGridPainter extends CustomPainter {
  final Color color;

  _MapGridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final dotPaint = Paint()
      ..color = color.withValues(alpha: 0.35)
      ..style = PaintingStyle.fill;

    for (double x = 0; x <= size.width; x += 32) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    for (double y = 0; y <= size.height; y += 32) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    for (double x = 24; x < size.width; x += 64) {
      for (double y = 24; y < size.height; y += 64) {
        canvas.drawCircle(Offset(x, y), 2.5, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MapGridPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
