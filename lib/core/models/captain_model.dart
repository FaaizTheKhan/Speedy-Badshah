class CaptainModel {
  final String id;
  final String name;
  final String phone;
  final String vehicleType;
  final String vehicleReg;
  final String vettingStatus; // 'pending', 'approved', 'rejected'
  final bool isOnline;

  CaptainModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.vehicleType,
    required this.vehicleReg,
    required this.vettingStatus,
    required this.isOnline,
  });

  factory CaptainModel.fromJson(Map<String, dynamic> json) {
    return CaptainModel(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      vehicleType: json['vehicleType'] as String,
      vehicleReg: json['vehicleReg'] as String,
      vettingStatus: json['vettingStatus'] as String,
      isOnline: json['isOnline'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'vehicleType': vehicleType,
      'vehicleReg': vehicleReg,
      'vettingStatus': vettingStatus,
      'isOnline': isOnline,
    };
  }
}
