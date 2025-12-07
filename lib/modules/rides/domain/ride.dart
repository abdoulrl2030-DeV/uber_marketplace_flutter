class Ride {
  final String id;
  final String passengerId;
  final String driverId;
  final String pickupLocation;
  final String dropoffLocation;
  final double pickupLat;
  final double pickupLng;
  final double dropoffLat;
  final double dropoffLng;
  final double distance; // em km
  final double duration; // em minutos
  final double amount; // preço final
  final double baseFare;
  final double surgeFare;
  final String status; // 'completed', 'cancelled', 'ongoing'
  final String rideType; // 'UberX', 'Premier', 'Moto', 'Eats'
  final DateTime startTime;
  final DateTime? endTime;
  final String? paymentMethod; // 'card', 'cash', 'wallet'
  final String? driverName;
  final String? driverImage;
  final String? passengerName;
  final String? passengerImage;
  final double? driverRating;
  final double? passengerRating;
  final bool hasRated;
  final String? notes;

  Ride({
    required this.id,
    required this.passengerId,
    required this.driverId,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.pickupLat,
    required this.pickupLng,
    required this.dropoffLat,
    required this.dropoffLng,
    required this.distance,
    required this.duration,
    required this.amount,
    required this.baseFare,
    required this.surgeFare,
    required this.status,
    required this.rideType,
    required this.startTime,
    this.endTime,
    this.paymentMethod,
    this.driverName,
    this.driverImage,
    this.passengerName,
    this.passengerImage,
    this.driverRating,
    this.passengerRating,
    required this.hasRated,
    this.notes,
  });

  factory Ride.fromJson(Map<String, dynamic> json) {
    return Ride(
      id: json['id'] ?? '',
      passengerId: json['passengerId'] ?? '',
      driverId: json['driverId'] ?? '',
      pickupLocation: json['pickupLocation'] ?? '',
      dropoffLocation: json['dropoffLocation'] ?? '',
      pickupLat: (json['pickupLat'] ?? 0.0).toDouble(),
      pickupLng: (json['pickupLng'] ?? 0.0).toDouble(),
      dropoffLat: (json['dropoffLat'] ?? 0.0).toDouble(),
      dropoffLng: (json['dropoffLng'] ?? 0.0).toDouble(),
      distance: (json['distance'] ?? 0.0).toDouble(),
      duration: (json['duration'] ?? 0.0).toDouble(),
      amount: (json['amount'] ?? 0.0).toDouble(),
      baseFare: (json['baseFare'] ?? 0.0).toDouble(),
      surgeFare: (json['surgeFare'] ?? 0.0).toDouble(),
      status: json['status'] ?? '',
      rideType: json['rideType'] ?? '',
      startTime: DateTime.parse(json['startTime'] ?? DateTime.now().toString()),
      endTime: json['endTime'] != null
          ? DateTime.parse(json['endTime'])
          : null,
      paymentMethod: json['paymentMethod'],
      driverName: json['driverName'],
      driverImage: json['driverImage'],
      passengerName: json['passengerName'],
      passengerImage: json['passengerImage'],
      driverRating: json['driverRating']?.toDouble(),
      passengerRating: json['passengerRating']?.toDouble(),
      hasRated: json['hasRated'] ?? false,
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'passengerId': passengerId,
      'driverId': driverId,
      'pickupLocation': pickupLocation,
      'dropoffLocation': dropoffLocation,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropoffLat': dropoffLat,
      'dropoffLng': dropoffLng,
      'distance': distance,
      'duration': duration,
      'amount': amount,
      'baseFare': baseFare,
      'surgeFare': surgeFare,
      'status': status,
      'rideType': rideType,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime?.toIso8601String(),
      'paymentMethod': paymentMethod,
      'driverName': driverName,
      'driverImage': driverImage,
      'passengerName': passengerName,
      'passengerImage': passengerImage,
      'driverRating': driverRating,
      'passengerRating': passengerRating,
      'hasRated': hasRated,
      'notes': notes,
    };
  }

  Ride copyWith({
    String? id,
    String? passengerId,
    String? driverId,
    String? pickupLocation,
    String? dropoffLocation,
    double? pickupLat,
    double? pickupLng,
    double? dropoffLat,
    double? dropoffLng,
    double? distance,
    double? duration,
    double? amount,
    double? baseFare,
    double? surgeFare,
    String? status,
    String? rideType,
    DateTime? startTime,
    DateTime? endTime,
    String? paymentMethod,
    String? driverName,
    String? driverImage,
    String? passengerName,
    String? passengerImage,
    double? driverRating,
    double? passengerRating,
    bool? hasRated,
    String? notes,
  }) {
    return Ride(
      id: id ?? this.id,
      passengerId: passengerId ?? this.passengerId,
      driverId: driverId ?? this.driverId,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      dropoffLocation: dropoffLocation ?? this.dropoffLocation,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      dropoffLat: dropoffLat ?? this.dropoffLat,
      dropoffLng: dropoffLng ?? this.dropoffLng,
      distance: distance ?? this.distance,
      duration: duration ?? this.duration,
      amount: amount ?? this.amount,
      baseFare: baseFare ?? this.baseFare,
      surgeFare: surgeFare ?? this.surgeFare,
      status: status ?? this.status,
      rideType: rideType ?? this.rideType,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      driverName: driverName ?? this.driverName,
      driverImage: driverImage ?? this.driverImage,
      passengerName: passengerName ?? this.passengerName,
      passengerImage: passengerImage ?? this.passengerImage,
      driverRating: driverRating ?? this.driverRating,
      passengerRating: passengerRating ?? this.passengerRating,
      hasRated: hasRated ?? this.hasRated,
      notes: notes ?? this.notes,
    );
  }

  String get statusDisplay {
    switch (status) {
      case 'completed':
        return 'Concluída';
      case 'cancelled':
        return 'Cancelada';
      case 'ongoing':
        return 'Em andamento';
      default:
        return status;
    }
  }

  String get statusIcon {
    switch (status) {
      case 'completed':
        return '✓';
      case 'cancelled':
        return '✕';
      case 'ongoing':
        return '→';
      default:
        return '•';
    }
  }
}
