class RiderModel {
  final String name;
  final String phone;
  final String riderId;

  const RiderModel({
    required this.name,
    required this.phone,
    required this.riderId,
  });

  factory RiderModel.fromJson(Map<String, dynamic> json) {
    return RiderModel(
      name: json['name']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      riderId: json['riderId']?.toString() ?? '',
    );
  }
}