import 'package:flutter/material.dart';
import 'package:order_management/core/utils/dialogs/reusable.widget.dart';
import 'package:order_management/data/model/order_model.dart';

class OrderHistoryTab extends StatelessWidget {
  final OrderModel order;

  const OrderHistoryTab({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    if (order.orderHistory.isEmpty) {
      return const EmptyMessage(message: 'No order history available.');
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      itemCount: order.orderHistory.length,
      itemBuilder: (context, index) {
        final item = order.orderHistory[index];

        return TimelineEntry(
          isLast: index == order.orderHistory.length - 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.event.toUpperCase(),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.description,
                style: const TextStyle(fontSize: 13),
              ),

              if (item.codAmount != null)
                Text(
                  'Collected COD: Rs. ${item.codAmount!.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 13),
                ),

              if (item.rider != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 18,
                      child: Icon(Icons.person, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.rider!.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            'Rider ID: ${item.rider!.riderId}',
                            style: const TextStyle(fontSize: 12),
                          ),
                          Text(
                            item.rider!.phone,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],

              if (item.date != null) ...[
                const SizedBox(height: 6),
                Text(
                  formatDate(item.date),
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class InvoiceHistoryTab extends StatelessWidget {
  final OrderModel order;

  const InvoiceHistoryTab({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    if (order.invoiceHistory.isEmpty) {
      return const EmptyMessage(message: 'No invoice history available.');
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      itemCount: order.invoiceHistory.length,
      itemBuilder: (context, index) {
        final invoice = order.invoiceHistory[index];

        return TimelineEntry(
          isLast: index == order.invoiceHistory.length - 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                invoice.status,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'LKR ${invoice.invoiceAmount.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 13),
              ),

              if (invoice.updatedBy != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 16,
                      child: Icon(Icons.person, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            invoice.updatedBy!.name,
                            style: const TextStyle(fontSize: 13),
                          ),
                          Text(
                            invoice.updatedBy!.email,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],

              if (invoice.date != null) ...[
                const SizedBox(height: 6),
                Text(
                  formatDate(invoice.date),
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class GeneralRemarkTab extends StatelessWidget {
  final OrderModel order;

  const GeneralRemarkTab({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    if (order.generalRemarks.isEmpty) {
      return const EmptyMessage(message: 'No remarks available.');
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      itemCount: order.generalRemarks.length,
      itemBuilder: (context, index) {
        final remark = order.generalRemarks[index];

        return TimelineEntry(
          isLast: index == order.generalRemarks.length - 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RemarkRow(
                label: 'Remarked By',
                value: remark.remarkedBy,
              ),
              RemarkRow(
                label: 'Remark',
                value: remark.description,
              ),
              RemarkRow(
                label: 'Tags',
                value: remark.tags.isEmpty
                    ? 'No Specified Tags'
                    : remark.tags.join(', '),
                isTag: true,
              ),
              RemarkRow(
                label: 'Remark Date',
                value: formatDate(remark.remarkDate),
              ),
              RemarkRow(
                label: 'Read By',
                value: remark.readByCount.toString(),
              ),
            ],
          ),
        );
      },
    );
  }
}