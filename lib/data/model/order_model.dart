import 'package:order_management/core/utils/enums.dart';
import 'package:order_management/core/utils/extensions/status.extension.dart';
import 'package:order_management/data/model/general_remark_model.dart';
import 'package:order_management/data/model/invoice_history_model.dart';
import 'package:order_management/data/model/merchant_model.dart';
import 'package:order_management/data/model/order_history_model.dart';
import 'package:order_management/data/model/order_remark.model.dart';
import 'package:order_management/data/model/warehouse_model.dart';

class OrderModel {
  final String id;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final OrderStatus status;
  final double totalAmount;
  final DateTime? orderDate;
  final String paymentStatus;
  final String deliveryAddress;
  final double latitude;
  final double longitude;

  // Existing remarks
  final List<OrderRemarkModel> remarks;

  // New fields
  final List<OrderHistoryModel> orderHistory;
  final List<InvoiceHistoryModel> invoiceHistory;
  final List<GeneralRemarkModel> generalRemarks;
  final MerchantModel? merchant;
  final WarehouseModel? originWarehouse;
  final WarehouseModel? destinationWarehouse;

  const OrderModel({
    required this.id,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.status,
    required this.totalAmount,
    required this.orderDate,
    required this.paymentStatus,
    required this.deliveryAddress,
    required this.latitude,
    required this.longitude,
    required this.remarks,
    required this.orderHistory,
    required this.invoiceHistory,
    required this.generalRemarks,
    this.merchant,
    this.originWarehouse,
    this.destinationWarehouse,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id']?.toString() ?? '',
      customerName: json['customerName']?.toString() ?? '',
      customerEmail: json['customerEmail']?.toString() ?? '',
      customerPhone: json['customerPhone']?.toString() ?? '',

      status: OrderStatusParser.fromString(
        json['status']?.toString() ?? '',
      ),

      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,

      orderDate: DateTime.tryParse(
        json['orderDate']?.toString() ?? '',
      ),

      paymentStatus: json['paymentStatus']?.toString() ?? '',
      deliveryAddress: json['deliveryAddress']?.toString() ?? '',

      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,

      remarks: (json['remarks'] as List? ?? [])
          .map((item) => OrderRemarkModel.fromJson(item))
          .toList(),

      orderHistory: (json['orderHistory'] as List? ?? [])
          .map((item) => OrderHistoryModel.fromJson(
                Map<String, dynamic>.from(item as Map),
              ))
          .toList(),

      invoiceHistory: (json['invoiceHistory'] as List? ?? [])
          .map((item) => InvoiceHistoryModel.fromJson(
                Map<String, dynamic>.from(item as Map),
              ))
          .toList(),

      generalRemarks: (json['generalRemarks'] as List? ?? [])
          .map((item) => GeneralRemarkModel.fromJson(
                Map<String, dynamic>.from(item as Map),
              ))
          .toList(),

      merchant: json['merchant'] is Map
          ? MerchantModel.fromJson(
              Map<String, dynamic>.from(json['merchant']),
            )
          : null,

      originWarehouse: json['originWarehouse'] is Map
          ? WarehouseModel.fromJson(
              Map<String, dynamic>.from(json['originWarehouse']),
            )
          : null,

      destinationWarehouse: json['destinationWarehouse'] is Map
          ? WarehouseModel.fromJson(
              Map<String, dynamic>.from(json['destinationWarehouse']),
            )
          : null,
    );
  }
}