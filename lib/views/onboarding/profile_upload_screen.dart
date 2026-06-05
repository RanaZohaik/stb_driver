import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:convert';
import 'dart:io';
import '../../core/storage/secure_storage_provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_palette.dart';
import '../../models/driver_model.dart';
import '../widgets/glass_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/custom_text_field.dart';

class ProfileUploadScreen extends ConsumerStatefulWidget {
  const ProfileUploadScreen({super.key});

  @override
  ConsumerState<ProfileUploadScreen> createState() =>
      _ProfileUploadScreenState();
}

class _ProfileUploadScreenState extends ConsumerState<ProfileUploadScreen> {
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _nameController = TextEditingController();

  XFile? _profilePhoto;
  XFile? _driverLicense;
  XFile? _nationalId;

  Future<void> _pickImage(String type) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (type == 'Profile Photo') _profilePhoto = image;
        if (type == 'Driver\'s License') _driverLicense = image;
        if (type == 'National ID') _nationalId = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Documents'),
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
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    'Upload your driver profile and documents',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: palette.textSecond,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  GlassCard(
                    isDark: palette.isDark,
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Driver name', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        CustomTextField(
                          controller: _nameController,
                          labelText: 'Full name',
                          prefixIcon: Icons.person_rounded,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: ListView(
                      children: [
                        _buildUploadField(
                          context,
                          'Profile Photo',
                          Icons.person_rounded,
                          palette,
                          _profilePhoto,
                        ),
                        const SizedBox(height: 16),
                        _buildUploadField(
                          context,
                          'Driver\'s License',
                          Icons.credit_card_rounded,
                          palette,
                          _driverLicense,
                        ),
                        const SizedBox(height: 16),
                        _buildUploadField(
                          context,
                          'National ID',
                          Icons.badge_rounded,
                          palette,
                          _nationalId,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    text: 'Next',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () async {
                      final storage = ref.read(secureStorageProvider);
                      final driverName = _nameController.text.trim().isNotEmpty
                          ? _nameController.text.trim()
                          : 'Driver';

                      await storage.write(
                        key: 'driver_profile',
                        value: jsonEncode(
                          DriverProfile(
                            id: 'driver_local',
                            name: driverName,
                            phone: '',
                            profilePhotoPath: _profilePhoto?.path,
                          ).toJson(),
                        ),
                      );

                      if (_profilePhoto != null) {
                        await storage.write(
                          key: 'profile_photo',
                          value: _profilePhoto!.path,
                        );
                      }
                      if (_driverLicense != null) {
                        await storage.write(
                          key: 'driver_license',
                          value: _driverLicense!.path,
                        );
                      }
                      if (_nationalId != null) {
                        await storage.write(
                          key: 'national_id',
                          value: _nationalId!.path,
                        );
                      }

                      if (!context.mounted) return;
                      context.push('/vehicle-registration');
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Widget _buildUploadField(
    BuildContext context,
    String label,
    IconData icon,
    AppPalette palette,
    XFile? file,
  ) {
    final isUploaded = file != null;

    return GlassCard(
      isDark: palette.isDark,
      padding: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => _pickImage(label),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isUploaded
                      ? palette.success.withValues(alpha: 0.1)
                      : palette.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isUploaded ? Icons.check_circle_rounded : icon,
                  size: 28,
                  color: isUploaded ? palette.success : palette.primary,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isUploaded ? 'File selected' : 'Tap to upload',
                      style: TextStyle(
                        fontSize: 12,
                        color: isUploaded
                            ? palette.success
                            : palette.textSecond,
                      ),
                    ),
                    if (isUploaded) const SizedBox(height: 8),
                    if (isUploaded)
                      SizedBox(
                        height: 80,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(File(file.path), fit: BoxFit.cover),
                        ),
                      ),
                  ],
                ),
              ),
              Icon(
                isUploaded ? Icons.check : Icons.cloud_upload_rounded,
                color: isUploaded ? palette.success : palette.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
