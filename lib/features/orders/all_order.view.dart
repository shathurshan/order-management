import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:order_management/core/utils/dialogs/popups.dart';
import 'package:order_management/core/utils/enums.dart';
import 'package:order_management/core/utils/extensions/status.extension.dart';
import 'package:order_management/data/model/order_model.dart';
import 'package:order_management/features/orders/orders.controller.dart';

class AllOrderView extends GetView<OrderController> {
  const AllOrderView({super.key});

  @override
  Widget build(BuildContext context) {
    // Get selected status from route arguments.
    final OrderStatus? selectedStatus = Get.arguments as OrderStatus?;

    // Generate the page title.
    final String pageTitle = selectedStatus == null
        ? 'All Orders'
        : '${selectedStatus.displayName} Orders';

    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          // Filter orders based on selected status.
          final List<OrderModel> filteredOrders = selectedStatus == null
              ? controller.orders
              : controller.orders
                  .where(
                    (order) => order.status == selectedStatus,
                  )
                  .toList();

          if (filteredOrders.isEmpty) {
            return Center(
              child: Text(
                'No ${selectedStatus?.displayName.toLowerCase() ?? ''} orders found.',
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),
            );
          }
          if (filteredOrders.isEmpty) {
            return const Center(
              child: Text('No orders found.'),
            );
          } else {
            return ListView.builder(
              itemCount: filteredOrders.length,
              itemBuilder: (context, index) {
                OrderModel order = filteredOrders[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(order.id),
                        Row(
                          children: [
                            Card(
                              color: order.status.color,
                              margin: const EdgeInsets.symmetric(vertical: 8.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 8.0, right: 8.0, bottom: 2),
                                child: Text(
                                  order.status.displayName,
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12),
                                ),
                              ),
                            ),
                            PopupMenuButton<OrderMenuAction>(
                              icon: const Icon(Icons.more_vert),
                              tooltip: 'More options',
                              onSelected: (action) {
                                switch (action) {
                                  case OrderMenuAction.history:
                                    showOrderHistoryDialog(context, order);
                                    break;

                                  case OrderMenuAction.remarks:
                                    showOrderHistoryDialog(
                                      context,
                                      order,
                                      initialTab: 2,
                                    );
                                    break;

                                  case OrderMenuAction.viewDetails:
                                    showOrderDetailsDialog(context, order);
                                    break;
                                }
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: OrderMenuAction.history,
                                  child: Row(
                                    children: [
                                      Icon(Icons.history, size: 20),
                                      SizedBox(width: 10),
                                      Text('History'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: OrderMenuAction.remarks,
                                  child: Row(
                                    children: [
                                      Icon(Icons.comment_outlined, size: 20),
                                      SizedBox(width: 10),
                                      Text('Remarks'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: OrderMenuAction.viewDetails,
                                  child: Row(
                                    children: [
                                      Icon(Icons.visibility_outlined, size: 20),
                                      SizedBox(width: 10),
                                      Text('View Details'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        }),
      ),
    );
  }
}
