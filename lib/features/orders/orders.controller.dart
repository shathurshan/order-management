import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:order_management/core/network/api_client.dart';
import 'package:order_management/data/model/order_model.dart';
import 'package:order_management/data/repositories/order_repository.dart';
import 'package:order_management/data/service/auth_service.dart';

class OrderController extends GetxController {
  late final OrderRepository orderRepository;

  final RxList<OrderModel> orders = <OrderModel>[].obs;
  final isLoading = false.obs;
  Logger logger = Logger();

  @override
  void onInit() async {
    final apiClient = ApiClient();
    final authService = AuthService(apiClient);
    orderRepository = OrderRepository(authService);
    await fetchOrders();
    super.onInit();
  }

  Future<void> fetchOrders() async {
    try {
      isLoading.value = true;

      final response = await orderRepository.fetchOrders();

      orders.value = response;

      logger.i('Fetched ${orders.length} orders successfully.');

      // Navigate to dashboard.
      // Get.offAllNamed(AppRouteNames.dashbord);
    } catch (e) {
     Get.snackbar(
        'Login Failed',
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
