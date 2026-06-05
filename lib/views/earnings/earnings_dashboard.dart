import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_palette.dart';
import '../widgets/glass_card.dart';
import '../widgets/primary_button.dart';

class EarningsDashboard extends StatelessWidget {
  const EarningsDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Earnings & Payouts'),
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
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GlassCard(
                    isDark: palette.isDark,
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Text(
                          'Current Balance',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '\$450.50',
                          style: theme.textTheme.headlineLarge?.copyWith(
                            fontSize: 48,
                            color: palette.primary,
                          ),
                        ),
                        const SizedBox(height: 32),
                        PrimaryButton(
                          text: 'Request Payout',
                          icon: Icons.account_balance_wallet_rounded,
                          onPressed: () {
                            context.push('/wallet'); // Request Payout Screen
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text('Daily Totals', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 16),
                  _buildEarningRow('Today', '\$120.50', palette),
                  _buildEarningRow('Yesterday', '\$85.00', palette),
                  _buildEarningRow('Monday', '\$245.00', palette),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEarningRow(String date, String amount, AppPalette palette) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: palette.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: palette.surfaceAlt,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.calendar_today_rounded,
                  size: 16,
                  color: palette.primary,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                date,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Text(
            amount,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
