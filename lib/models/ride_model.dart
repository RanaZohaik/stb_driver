enum RideStatus {
  requested('REQUESTED'),
  searching('SEARCHING'),
  assigned('ASSIGNED'),
  driverArriving('DRIVER_ARRIVING'),
  arrived('ARRIVED'),
  started('STARTED'),
  completed('COMPLETED'),
  cancelled('CANCELLED'),
  noDriverFound('NO_DRIVER_FOUND'),
  expired('EXPIRED');

  final String value;
  const RideStatus(this.value);

  static RideStatus fromString(String s) => RideStatus.values.firstWhere(
        (e) => e.value == s.toUpperCase(),
        orElse: () => RideStatus.requested,
      );
}

enum ServiceType {
  standard('standard'),
  premium('premium');

  final String value;
  const ServiceType(this.value);

  static ServiceType fromString(String s) => ServiceType.values.firstWhere(
        (e) => e.value == s.toLowerCase(),
        orElse: () => ServiceType.standard,
      );
}

class RideLocation {
  final double lat;
  final double lng;
  final String address;

  const RideLocation({
    required this.lat,
    required this.lng,
    required this.address,
  });

  factory RideLocation.fromJson(Map<String, dynamic> json) {
    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }
    return RideLocation(
      lat: parseDouble(json['lat'] ?? json['latitude']),
      lng: parseDouble(json['lng'] ?? json['longitude']),
      address: json['address'] as String? ?? json['formatted_address'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lng': lng,
        'address': address,
      };
}

class Ride {
  final String id;
  final RideStatus status;

  final RideLocation pickupLocation;
  final RideLocation dropLocation;

  final String riderId;
  final String? driverId;

  final double estimatedFare;
  final double? finalFare;

  final ServiceType serviceType;

  final DateTime requestedAt;
  final DateTime? startedAt;
  final DateTime? completedAt;

  const Ride({
    required this.id,
    required this.status,
    required this.pickupLocation,
    required this.dropLocation,
    required this.riderId,
    this.driverId,
    required this.estimatedFare,
    this.finalFare,
    required this.serviceType,
    required this.requestedAt,
    this.startedAt,
    this.completedAt,
  });

  factory Ride.fromJson(Map<String, dynamic> json) {
    return Ride(
      id: json['id']?.toString() ?? '',
      status: RideStatus.fromString(json['status'] as String? ?? ''),
      pickupLocation: RideLocation.fromJson(json['pickupLocation'] ?? json['pickup_location'] ?? {}),
      dropLocation: RideLocation.fromJson(json['dropLocation'] ?? json['drop_location'] ?? {}),
      riderId: json['riderId']?.toString() ?? json['rider_id']?.toString() ?? '',
      driverId: json['driverId']?.toString() ?? json['driver_id']?.toString(),
      estimatedFare: (json['estimatedFare'] ?? json['estimated_fare'] as num?)?.toDouble() ?? 0.0,
      finalFare: (json['finalFare'] ?? json['final_fare'] as num?)?.toDouble(),
      serviceType: ServiceType.fromString(json['serviceType'] as String? ?? json['service_type'] as String? ?? ''),
      requestedAt: json['requestedAt'] != null 
          ? DateTime.tryParse(json['requestedAt']) ?? DateTime.now() 
          : (json['requested_at'] != null ? DateTime.tryParse(json['requested_at']) ?? DateTime.now() : DateTime.now()),
      startedAt: json['startedAt'] != null 
          ? DateTime.tryParse(json['startedAt']) 
          : (json['started_at'] != null ? DateTime.tryParse(json['started_at']) : null),
      completedAt: json['completedAt'] != null 
          ? DateTime.tryParse(json['completedAt']) 
          : (json['completed_at'] != null ? DateTime.tryParse(json['completed_at']) : null),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'status': status.value,
        'pickup_location': pickupLocation.toJson(),
        'drop_location': dropLocation.toJson(),
        'rider_id': riderId,
        'driver_id': driverId,
        'estimated_fare': estimatedFare,
        'final_fare': finalFare,
        'service_type': serviceType.value,
        'requested_at': requestedAt.toIso8601String(),
        'started_at': startedAt?.toIso8601String(),
        'completed_at': completedAt?.toIso8601String(),
      };

  Ride copyWith({
    String? id,
    RideStatus? status,
    RideLocation? pickupLocation,
    RideLocation? dropLocation,
    String? riderId,
    String? driverId,
    double? estimatedFare,
    double? finalFare,
    ServiceType? serviceType,
    DateTime? requestedAt,
    DateTime? startedAt,
    DateTime? completedAt,
  }) {
    return Ride(
      id: id ?? this.id,
      status: status ?? this.status,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      dropLocation: dropLocation ?? this.dropLocation,
      riderId: riderId ?? this.riderId,
      driverId: driverId ?? this.driverId,
      estimatedFare: estimatedFare ?? this.estimatedFare,
      finalFare: finalFare ?? this.finalFare,
      serviceType: serviceType ?? this.serviceType,
      requestedAt: requestedAt ?? this.requestedAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
