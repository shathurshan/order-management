import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:order_management/core/routes/route.names.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.only(top: 50, left: 20, right: 20),
        children: [
          Text(
            'Order Management',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          ListTile(
            title: const Text('Orders'),
            onTap: () {
              Get.toNamed(AppRouteNames.orders);
            },
          ),
          ListTile(
            title: const Text('Item 2'),
            onTap: () {
              // Update the state of the app.
              // ...
            },
          ),
        ],
      ),
    );
  }
}
