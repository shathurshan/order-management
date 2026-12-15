import 'package:get/get.dart';
import 'package:order_management/features/orders/orders.controller.dart';

class OrdersBindings extends Bindings{
  @override
  void dependencies() {
    Get.put(OrderController());
  }
}