class DriverProfile {
  final String id;
  final String name;
  final String phone;
  final String? profilePhotoPath;
  final Map<String, String?> documents; // e.g., {"license": path}

  DriverProfile({
    required this.id,
    required this.name,
    required this.phone,
    this.profilePhotoPath,
    Map<String, String?>? documents,
  }) : documents = documents ?? {};

  factory DriverProfile.fromJson(Map<String, dynamic> json) => DriverProfile(
    id: json['id']?.toString() ?? '',
    name: json['name'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    profilePhotoPath: json['profilePhotoPath'] as String?,
    documents:
        (json['documents'] as Map<String, dynamic>?)?.map(
          (k, v) => MapEntry(k, v as String?),
        ) ??
        {},
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'phone': phone,
    'profilePhotoPath': profilePhotoPath,
    'documents': documents,
  };
}
