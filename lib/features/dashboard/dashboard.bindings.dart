import 'package:get/get.dart';
import 'package:order_management/features/dashboard/dashboard.controller.dart';

class DashBoardBindings extends Bindings{
  @override
  void dependencies() {
    Get.put(DashBoardController());
  }
}