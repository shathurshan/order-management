import 'rider_model.dart';

class OrderHistoryModel {
  final String event;
  final DateTime? date;
  final String description;
  final double? codAmount;
  final RiderModel? rider;

  const OrderHistoryModel({
    required this.event,
    this.date,
    required this.description,
    this.codAmount,
    this.rider,
  });

  factory OrderHistoryModel.fromJson(Map<String, dynamic> json) {
    return OrderHistoryModel(
      event: json['event']?.toString() ?? '',
      date: DateTime.tryParse(json['date']?.toString() ?? ''),
      description: json['description']?.toString() ?? '',
      codAmount: (json['codAmount'] as num?)?.toDouble(),
      rider: json['rider'] is Map
          ? RiderModel.fromJson(
              Map<String, dynamic>.from(json['rider']),
            )
          : null,
    );
  }
}