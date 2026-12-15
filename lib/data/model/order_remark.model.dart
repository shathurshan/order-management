
class OrderRemarkModel {
  final String message;

  const OrderRemarkModel({
    required this.message,
  });

  factory OrderRemarkModel.fromJson(dynamic json) {
    // Current Postman response: "Order received"
    if (json is String) {
      return OrderRemarkModel(message: json);
    }

    // Also supports future API response:
    // {"message": "Order received"}
    if (json is Map) {
      return OrderRemarkModel(
        message: json['message']?.toString() ?? '',
      );
    }

    return const OrderRemarkModel(message: '');
  }
}
