import 'package:flutter/material.dart';
import 'package:order_management/data/model/order_model.dart';

const Color _timelineColor = Color(0xFF48BFE3);

class TimelineEntry extends StatelessWidget {
  final Widget child;
  final bool isLast;

  const TimelineEntry({super.key, 
    required this.child,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 22,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: const BoxDecoration(
                    color: _timelineColor,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: _timelineColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

class RemarkRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTag;

  const RemarkRow({super.key, 
    required this.label,
    required this.value,
    this.isTag = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label :',
              style: const TextStyle(fontSize: 12),
            ),
          ),
          const Text(': ', style: TextStyle(fontSize: 12)),
          Expanded(
            child: isTag
                ? Wrap(
                    children: value.split(', ').map((tag) {
                      return Container(
                        margin: const EdgeInsets.only(right: 4, bottom: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 11,
                          ),
                        ),
                      );
                    }).toList(),
                  )
                : Text(
                    value,
                    style: const TextStyle(fontSize: 12),
                  ),
          ),
        ],
      ),
    );
  }
}

class OrderSummary extends StatelessWidget {
  final OrderModel order;

  const OrderSummary({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final codAmount = order.orderHistory
        .where((item) => item.codAmount != null)
        .fold<double>(0, (total, item) => total + item.codAmount!);

    return TimelineEntry(
      isLast: false,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.receipt_long,
            color: _timelineColor,
            size: 42,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.id,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),
                Text('Total Amount: LKR ${order.totalAmount.toStringAsFixed(2)}'),
                Text('Payment Status: ${order.paymentStatus}'),
                if (codAmount > 0)
                  Text('COD: LKR ${codAmount.toStringAsFixed(2)}'),
                Text('Created on: ${formatDate(order.orderDate)}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DetailSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const DetailSection({super.key, 
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return TimelineEntry(
      isLast: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class DetailText extends StatelessWidget {
  final String label;
  final String? value;

  const DetailText({super.key, 
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    if (value == null || value!.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        '$label: $value',
        style: const TextStyle(fontSize: 13),
      ),
    );
  }
}

class EmptyMessage extends StatelessWidget {
  final String message;

  const EmptyMessage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        style: const TextStyle(color: Colors.grey),
      ),
    );
  }
}

String formatDate(DateTime? date) {
  if (date == null) return 'Not available';

  final local = date.toLocal();

  String twoDigits(int value) => value.toString().padLeft(2, '0');

  return '${twoDigits(local.day)}/${twoDigits(local.month)}/${local.year} '
      '${twoDigits(local.hour)}:${twoDigits(local.minute)}';
}