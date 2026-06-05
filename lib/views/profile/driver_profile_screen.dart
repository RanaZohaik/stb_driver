import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_palette.dart';
import '../../controllers/profile_controller.dart';
import '../../models/driver_model.dart';
import '../../models/kyc_model.dart';
import '../widgets/glass_card.dart';
import '../widgets/primary_button.dart';

class DriverProfileScreen extends ConsumerStatefulWidget {
  const DriverProfileScreen({super.key});

  @override
  ConsumerState<DriverProfileScreen> createState() =>
      _DriverProfileScreenState();
}

class _DriverProfileScreenState extends ConsumerState<DriverProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final profile = ref.read(profileProvider).profile;
    _nameController.text = profile?.name ?? '';
    _phoneController.text = profile?.phone ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileProvider);
    final notifier = ref.read(profileProvider.notifier);
    final palette = context.palette;
    final isKycApproved =
        state.kycStatus == KycStatus.verified ||
        state.kycStatus == KycStatus.manuallyApproved;
    final kycColor = state.kycStatus == KycStatus.verified
        ? palette.success
        : state.kycStatus == KycStatus.failed
        ? palette.error
        : palette.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Profile'),
        backgroundColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              GlassCard(
                isDark: palette.isDark,
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundImage: state.profile?.profilePhotoPath != null
                          ? FileImage(File(state.profile!.profilePhotoPath!))
                          : null,
                      child: state.profile?.profilePhotoPath == null
                          ? const Icon(Icons.person_rounded, size: 36)
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.profile?.name ?? 'No name',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            state.profile?.phone ?? 'No phone',
                            style: TextStyle(color: palette.textSecond),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'KYC: ${state.kycStatus.label}',
                            style: TextStyle(color: palette.muted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              GlassCard(
                isDark: palette.isDark,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Admin KYC Status',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Only the admin can update this record. The app displays the latest verified decision only.',
                      style: TextStyle(color: palette.textSecond),
                    ),
                    const SizedBox(height: 10),
                    if (!isKycApproved)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: palette.warning.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: palette.warning.withValues(alpha: 0.25)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.lock_rounded, color: palette.warning, size: 16),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Driver features unlock after KYC approval.',
                                style: TextStyle(color: palette.warning, fontSize: 12, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: kycColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: kycColor.withValues(alpha: 0.18),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.verified_user_rounded, color: kycColor),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              state.kycStatus.label,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: kycColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Personal Info',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              GlassCard(
                isDark: palette.isDark,
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Full name'),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: 'Phone number',
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    PrimaryButton(
                      text: 'Save Personal Info',
                      onPressed: isKycApproved
                          ? () async {
                              await notifier.saveProfile(
                                DriverProfile(
                                  id: state.profile?.id ?? 'driver-1',
                                  name: _nameController.text.trim(),
                                  phone: _phoneController.text.trim(),
                                  profilePhotoPath: state.profile?.profilePhotoPath,
                                  documents: state.profile?.documents,
                                ),
                              );
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Personal info saved locally.'),
                                ),
                              );
                            }
                          : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text('Documents', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              GlassCard(
                isDark: palette.isDark,
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    if (state.profile?.documents.entries.isEmpty ?? true)
                      Text('No documents uploaded')
                    else
                      ...state.profile!.documents.entries.map(
                        (e) => ListTile(
                          leading: e.value != null
                              ? SizedBox(
                                  width: 56,
                                  height: 56,
                                  child: Image.file(
                                    File(e.value!),
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : const Icon(Icons.insert_drive_file_rounded),
                          title: Text(e.key),
                          subtitle: Text(e.value ?? 'No file'),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text('Vehicles', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              GlassCard(
                isDark: palette.isDark,
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: state.vehicles.isEmpty
                      ? [const Text('No vehicles registered')]
                      : state.vehicles
                            .map(
                              (v) => ListTile(
                                leading: v.photoPath != null
                                    ? SizedBox(
                                        width: 56,
                                        height: 56,
                                        child: Image.file(
                                          File(v.photoPath!),
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : const Icon(Icons.directions_car_rounded),
                                title: Text('${v.make} ${v.model}'),
                                subtitle: Text(
                                  '${v.licensePlate} • ${v.color}',
                                ),
                              ),
                            )
                            .toList(),
                ),
              ),
              const SizedBox(height: 12),
              GlassCard(
                isDark: palette.isDark,
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'How KYC works',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'The app shows only the admin-managed KYC result. Pending, Under Review, Verified, Failed, and Retry are all driven by the backend/admin process.',
                      style: TextStyle(color: palette.textSecond),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
