import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:order_management/features/dashboard/dashboard.controller.dart';
import 'package:order_management/features/dashboard/widget/finance_card.dart';
import 'package:order_management/features/dashboard/widget/order_card.dart';
import 'package:order_management/features/dashboard/widget/status_card.dart';
import 'package:order_management/widgets/app_drawer.dart';

class DashBoardView extends GetView<DashBoardController> {
   DashBoardView({super.key});

  final GlobalKey<ScaffoldState> scaffoldKey =
      GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            scaffoldKey.currentState?.openDrawer();
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderCard(),
              FinalncialCard(),
              StatusCard(),
            ],
          ),
        ),
      ),
      drawer: AppDrawer(),
    );
  }
}
