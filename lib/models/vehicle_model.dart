class Vehicle {
  final String make;
  final String model;
  final String licensePlate;
  final String color;
  final String? photoPath;

  Vehicle({
    required this.make,
    required this.model,
    required this.licensePlate,
    required this.color,
    this.photoPath,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
    make: json['make'] as String? ?? '',
    model: json['model'] as String? ?? '',
    licensePlate:
        json['licensePlate'] as String? ??
        json['license_plate'] as String? ??
        '',
    color: json['color'] as String? ?? '',
    photoPath: json['photoPath'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'make': make,
    'model': model,
    'licensePlate': licensePlate,
    'color': color,
    'photoPath': photoPath,
  };
}
