import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_palette.dart';
import '../widgets/glass_card.dart';
import '../widgets/primary_button.dart';

class KycStatusScreen extends StatefulWidget {
  const KycStatusScreen({super.key});

  @override
  State<KycStatusScreen> createState() => _KycStatusScreenState();
}

class _KycStatusScreenState extends State<KycStatusScreen> {
  static const _adminReviewMessage =
      'Your documents are submitted for admin review. '
      'KYC approval is handled by the admin team, not automatically in the app.';

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('KYC Status'),
        backgroundColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [palette.primary.withValues(alpha: 0.1), palette.bg],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.3],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 96, 20, 28),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: GlassCard(
                    isDark: palette.isDark,
                    padding: const EdgeInsets.symmetric(
                      vertical: 28.0,
                      horizontal: 20.0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      transitionBuilder: (child, animation) =>
                          ScaleTransition(scale: animation, child: child),
                      child: Icon(
                        Icons.admin_panel_settings_rounded,
                        key: const ValueKey<String>('admin-review'),
                        size: 100,
                        color: palette.warning,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: palette.warning.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: palette.warning.withValues(alpha: 0.25)),
                      ),
                      child: Text(
                        'KYC is under progress',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: palette.warning,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'KYC Under Admin Review',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: palette.text,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '$_adminReviewMessage\n\n'
                      'Driver features stay locked until the admin approves your documents. Once approved, the status will update in your profile and dashboard.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: palette.textSecond,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: palette.surfaceAlt.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: palette.border.withValues(alpha: 0.35)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Review progress', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: 0.45,
                              minHeight: 8,
                              backgroundColor: palette.border.withValues(alpha: 0.3),
                              valueColor: AlwaysStoppedAnimation<Color>(palette.warning),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Step 1 of 3: Documents are being reviewed by the admin team. Once approved, you can go online, access earnings, and use driver features.',
                            style: theme.textTheme.bodySmall?.copyWith(color: palette.textSecond, height: 1.35),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    PrimaryButton(
                      text: 'Continue to Dashboard',
                      icon: Icons.rocket_launch_rounded,
                      onPressed: () => context.go('/dashboard'),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Admin approval is required before the driver can go online or access other driver features.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: palette.textSecond,
                      ),
                    ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
