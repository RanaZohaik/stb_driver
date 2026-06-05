import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../core/storage/secure_storage_provider.dart';
import '../../models/vehicle_model.dart';
import '../../core/theme/app_palette.dart';
import '../widgets/glass_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/custom_text_field.dart';

class VehicleRegistrationScreen extends ConsumerStatefulWidget {
  const VehicleRegistrationScreen({super.key});

  @override
  ConsumerState<VehicleRegistrationScreen> createState() =>
      _VehicleRegistrationScreenState();
}

class _VehicleRegistrationScreenState
    extends ConsumerState<VehicleRegistrationScreen> {
  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();

  final List<_VehicleFormData> _vehicles = [];

  @override
  void initState() {
    super.initState();
    _addVehicle();
  }

  void _addVehicle() {
    setState(() => _vehicles.add(_VehicleFormData()));
  }

  void _removeVehicle(int index) {
    setState(() {
      _vehicles[index].dispose();
      _vehicles.removeAt(index);
    });
  }

  Future<void> _pickImage(int index) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _vehicles[index].photoPath = image.path);
    }
  }

  Future<void> _submit() async {
    setState(() => _isLoading = true);
    try {
      final secureStorage = ref.read(secureStorageProvider);
      final vehiclesJson = _vehicles
          .map((v) => v.toVehicle().toJson())
          .toList();
      await secureStorage.write(
        key: 'vehicles',
        value: jsonEncode(vehiclesJson),
      );

      if (!mounted) return;
      context.push('/kyc-status');
    } catch (e) {
      // ignore errors for now
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    for (final v in _vehicles) {
      v.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vehicle Registration'),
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
                    'Enter your vehicle details',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: palette.textSecond,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'You can add multiple vehicles',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: palette.textSecond,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _addVehicle,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Vehicle'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.separated(
                      itemCount: _vehicles.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final data = _vehicles[index];
                        return GlassCard(
                          isDark: palette.isDark,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Vehicle ${index + 1}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if (_vehicles.length > 1)
                                    IconButton(
                                      onPressed: () => _removeVehicle(index),
                                      icon: const Icon(
                                        Icons.delete_outline_rounded,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              CustomTextField(
                                controller: data.makeController,
                                labelText: 'Vehicle Make (e.g. Toyota)',
                                prefixIcon: Icons.directions_car_rounded,
                              ),
                              const SizedBox(height: 12),
                              CustomTextField(
                                controller: data.modelController,
                                labelText: 'Vehicle Model (e.g. Prius)',
                                prefixIcon: Icons.car_rental_rounded,
                              ),
                              const SizedBox(height: 12),
                              CustomTextField(
                                controller: data.plateController,
                                labelText: 'License Plate Number',
                                prefixIcon: Icons.pin_rounded,
                              ),
                              const SizedBox(height: 12),
                              CustomTextField(
                                controller: data.colorController,
                                labelText: 'Vehicle Color',
                                prefixIcon: Icons.color_lens_rounded,
                              ),
                              const SizedBox(height: 12),
                              InkWell(
                                onTap: () => _pickImage(index),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 56,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: palette.primary.withValues(
                                          alpha: 0.06,
                                        ),
                                        image: data.photoPath != null
                                            ? DecorationImage(
                                                image: FileImage(
                                                  File(data.photoPath!),
                                                ),
                                                fit: BoxFit.cover,
                                              )
                                            : null,
                                      ),
                                      child: data.photoPath == null
                                          ? Icon(
                                              Icons.camera_alt_rounded,
                                              color: palette.primary,
                                            )
                                          : null,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        data.photoPath == null
                                            ? 'Tap to add vehicle photo (optional)'
                                            : 'Photo selected',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    text: 'Submit KYC Application',
                    isLoading: _isLoading,
                    icon: Icons.check_circle_outline_rounded,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Helper class to manage form controllers for a single vehicle
class _VehicleFormData {
  final makeController = TextEditingController();
  final modelController = TextEditingController();
  final plateController = TextEditingController();
  final colorController = TextEditingController();
  String? photoPath;

  void dispose() {
    makeController.dispose();
    modelController.dispose();
    plateController.dispose();
    colorController.dispose();
  }

  Vehicle toVehicle() {
    return Vehicle(
      make: makeController.text.trim(),
      model: modelController.text.trim(),
      licensePlate: plateController.text.trim(),
      color: colorController.text.trim(),
      photoPath: photoPath,
    );
  }
}
