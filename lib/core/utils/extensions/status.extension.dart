import 'package:flutter/material.dart';
import 'package:order_management/core/utils/enums.dart';

extension OrderStatusExtension on OrderStatus {
  String get displayName {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
      case OrderStatus.completed:
        return 'Completed';
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.processing:
        return Colors.blue;
      case OrderStatus.shipped:
        return Colors.purple;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
      case OrderStatus.completed:
        return Colors.teal;
    }
  }
}

extension OrderStatusParser on OrderStatus {
  static OrderStatus fromString(String status) {
    return OrderStatus.values.firstWhere(
      (value) => value.name.toLowerCase() == status.toLowerCase().trim(),
      orElse: () => OrderStatus.pending,
    );
  }
}