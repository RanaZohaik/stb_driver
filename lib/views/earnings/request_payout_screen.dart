import 'package:flutter/material.dart';
import '../../core/theme/app_palette.dart';
import '../widgets/glass_card.dart';
import '../widgets/primary_button.dart';

class RequestPayoutScreen extends StatelessWidget {
  const RequestPayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Request Payout'), backgroundColor: Colors.transparent),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [palette.primary.withValues(alpha: 0.08), palette.bg],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 92, 24, 24),
              child: GlassCard(
                isDark: palette.isDark,
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Available Balance', style: theme.textTheme.bodyMedium?.copyWith(color: palette.textSecond)),
                    const SizedBox(height: 8),
                    Text('\$450.50', style: theme.textTheme.headlineLarge?.copyWith(color: palette.primary, fontSize: 42)),
                    const SizedBox(height: 24),
                    const TextField(
                      decoration: InputDecoration(labelText: 'Amount to withdraw', border: OutlineInputBorder(), prefixText: '\$ '),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    const TextField(
                      decoration: InputDecoration(labelText: 'Bank Account / IBAN', border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      text: 'Submit Request',
                      icon: Icons.send_rounded,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payout requested. Awaiting admin approval.')));
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
