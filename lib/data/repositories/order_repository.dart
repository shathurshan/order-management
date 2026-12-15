import 'package:order_management/data/model/order_model.dart';
import 'package:order_management/data/service/auth_service.dart';

class OrderRepository {
  final AuthService authService;

  OrderRepository(this.authService);

  Future<List<OrderModel>> fetchOrders() async {
    return await authService.fetchOrders();
  }
}
