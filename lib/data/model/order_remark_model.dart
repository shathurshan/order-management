class OrderRemarkModel {
  final String message;

  const OrderRemarkModel({
    required this.message,
  });

  factory OrderRemarkModel.fromJson(dynamic json) {
    if (json is String) {
      return OrderRemarkModel(message: json);
    }

    if (json is Map) {
      return OrderRemarkModel(
        message: json['message']?.toString() ?? '',
      );
    }

    return const OrderRemarkModel(message: '');
  }
}