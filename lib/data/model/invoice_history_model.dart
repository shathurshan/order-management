import 'admin_model.dart';

class InvoiceHistoryModel {
  final String status;
  final double invoiceAmount;
  final DateTime? date;
  final AdminModel? updatedBy;

  const InvoiceHistoryModel({
    required this.status,
    required this.invoiceAmount,
    this.date,
    this.updatedBy,
  });

  factory InvoiceHistoryModel.fromJson(Map<String, dynamic> json) {
    return InvoiceHistoryModel(
      status: json['status']?.toString() ?? '',
      invoiceAmount:
          (json['invoiceAmount'] as num?)?.toDouble() ?? 0.0,
      date: DateTime.tryParse(json['date']?.toString() ?? ''),
      updatedBy: json['updatedBy'] is Map
          ? AdminModel.fromJson(
              Map<String, dynamic>.from(json['updatedBy']),
            )
          : null,
    );
  }
}