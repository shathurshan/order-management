import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:order_management/core/routes/route.names.dart';
import 'package:order_management/core/utils/enums.dart';
import 'package:order_management/features/orders/orders.controller.dart';

class OrderView extends GetView<OrderController> {
  OrderView({super.key});

  final orderMenuItems = [
    OrderMenuCard(
      value: '234.1k',
      title: 'All orders',
      icon: Icons.other_houses_outlined,
      color: Colors.green,
    ),
    OrderMenuCard(
      value: '122.3k',
      title: 'Pending orders',
      icon: Icons.pending,
      color: Colors.blue,
      arguments: OrderStatus.pending,
    ),
    OrderMenuCard(
      value: '678.7k',
      title: 'Cancelled orders',
      icon: Icons.cancel_outlined,
      color: Colors.red,
      arguments: OrderStatus.cancelled,
    ),
    OrderMenuCard(
      value: '678.7k',
      title: 'Processing orders',
      icon: Icons.precision_manufacturing,
      color: Colors.orange,
      arguments: OrderStatus.processing,
    ),
    OrderMenuCard(
      value: '678.7k',
      title: 'Shipped orders',
      icon: Icons.shield_moon_rounded,
      color: Colors.orange,
      arguments: OrderStatus.shipped,
    ),
    OrderMenuCard(
      value: '101.1k',
      title: 'Confirmed orders',
      icon: Icons.verified,
      color: Colors.green,
      arguments: OrderStatus.completed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Orders"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding:
              const EdgeInsets.only(top: 6, left: 16, right: 16, bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: orderMenuItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 40,
                  childAspectRatio: 2.0,
                ),
                itemBuilder: (context, index) {
                  return _buildStatItem(orderMenuItems[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildStatItem(OrderMenuCard stat) {
  return InkWell(
    onTap: () {
      Get.toNamed(
        AppRouteNames.allOrders,
        arguments: stat.arguments,
      );
    },
    child: Card(
      elevation: 4,
      color: Colors.white,
      shadowColor: Colors.black.withOpacity(0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: stat.color.withOpacity(0.10),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                stat.icon,
                color: stat.color,
                size: 38,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stat.value,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    stat.title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                      height: 1.2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class OrderMenuCard {
  final String value;
  final String title;
  final IconData icon;
  final Color color;
  final dynamic arguments;

  OrderMenuCard({
    required this.value,
    required this.title,
    required this.icon,
    required this.color,
    this.arguments,
  });
}
