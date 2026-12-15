import 'package:get/get.dart';
import 'package:order_management/core/routes/route.names.dart';
import 'package:order_management/features/dashboard/dashboard.bindings.dart';
import 'package:order_management/features/dashboard/dashboard.view.dart';
import 'package:order_management/features/login/login.view.dart';
import 'package:order_management/features/orders/all_order.view.dart';
import 'package:order_management/features/orders/order.view.dart';
import 'package:order_management/features/orders/orders.bindings.dart';


class Routes{
  static List<GetPage> routes = [
    GetPage(
      name: AppRouteNames.login,
      page: () => const LoginView(),
    ),
    GetPage(
      name: AppRouteNames.dashbord,
      page: () =>  DashBoardView(),
      bindings: [
        DashBoardBindings(),
        OrdersBindings(),
      ],
    ),
    GetPage(
      name: AppRouteNames.orders,
      page: () =>  OrderView(),
      bindings: [
        OrdersBindings(),
      ],
    ),
     GetPage(
      name: AppRouteNames.allOrders,
      page: () =>  AllOrderView(),
      bindings: [
        OrdersBindings(),
      ],
    ),
  ];
}