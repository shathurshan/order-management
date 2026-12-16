import 'package:flutter/material.dart';
import 'package:order_management/core/utils/dialogs/order_popup_dialog.dart';
import 'package:order_management/core/utils/dialogs/reusable.widget.dart';
import 'package:order_management/data/model/order_model.dart';
import 'package:order_management/data/service/google_maps_service.dart';

const Color _timelineColor = Color(0xFF48BFE3);

Future<void> showOrderHistoryDialog(
  BuildContext context,
  OrderModel order, {
  int initialTab = 0,
}) {
  return showDialog(
    context: context,
    barrierDismissible: true,
    builder: (dialogContext) {
      return DefaultTabController(
        length: 3,
        initialIndex: initialTab,
        child: Dialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 24,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 650,
              maxHeight: MediaQuery.of(context).size.height * 0.82,
            ),
            child: Column(
              children: [
                // Close button
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    icon: const Icon(Icons.close),
                  ),
                ),

                // Tabs
                TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  labelColor: Colors.black87,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: _timelineColor,
                  indicatorWeight: 3,
                  labelStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: const [
                    Tab(text: 'Order History'),
                    Tab(text: 'Invoice History'),
                    Tab(text: 'General Remark'),
                  ],
                ),

                const SizedBox(height: 12),

                // Tab content
                Expanded(
                  child: TabBarView(
                    children: [
                      OrderHistoryTab(order: order),
                      InvoiceHistoryTab(order: order),
                      GeneralRemarkTab(order: order),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Future<void> showOrderDetailsDialog(
  BuildContext context,
  OrderModel order,
) {
  return showDialog(
    context: context,
    barrierDismissible: true,
    builder: (dialogContext) {
      return Dialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 24,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 650,
            maxHeight: MediaQuery.of(context).size.height * 0.82,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Spacer(),
                  const Text(
                    'View Order Details',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OrderSummary(order: order),
                      const SizedBox(height: 24),
                      DetailSection(
                        title: 'Merchant Details',
                        children: [
                          DetailText(
                            label: 'Merchant',
                            value: order.merchant?.name,
                          ),
                          DetailText(
                            label: 'Merchant ID',
                            value: order.merchant?.id,
                          ),
                          DetailText(
                            label: 'Email',
                            value: order.merchant?.email,
                          ),
                          DetailText(
                            label: 'Phone',
                            value: order.merchant?.phone,
                          ),
                          DetailText(
                            label: 'Address',
                            value: order.merchant?.address,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      DetailSection(
                        title: 'Customer Details',
                        children: [
                          DetailText(
                            label: 'Name',
                            value: order.customerName,
                          ),
                          DetailText(
                            label: 'Email',
                            value: order.customerEmail,
                          ),
                          DetailText(
                            label: 'Phone',
                            value: order.customerPhone,
                          ),
                          DetailText(
                            label: 'Delivery Address',
                            value: order.deliveryAddress,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      DetailSection(
                        title: 'Origin Warehouse',
                        children: [
                          DetailText(
                            label: 'Name',
                            value: order.originWarehouse?.name,
                          ),
                          DetailText(
                            label: 'Address',
                            value: order.originWarehouse?.address,
                          ),
                          DetailText(
                            label: 'Contact Person',
                            value: order.originWarehouse?.contactPerson,
                          ),
                          DetailText(
                            label: 'Phone',
                            value: order.originWarehouse?.phone,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      DetailSection(
                        title: 'Destination Warehouse',
                        children: [
                          DetailText(
                            label: 'Name',
                            value: order.destinationWarehouse?.name,
                          ),
                          DetailText(
                            label: 'Address',
                            value: order.destinationWarehouse?.address,
                          ),
                          DetailText(
                            label: 'Contact Person',
                            value: order.destinationWarehouse?.contactPerson,
                          ),
                          DetailText(
                            label: 'Phone',
                            value: order.destinationWarehouse?.phone,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Shipment Navigation',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    try {
                      await GoogleMapsService().navigateTo(
                        latitude: order.latitude,
                        longitude: order.longitude,
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(e.toString()),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.navigation),
                  label: const Text('Navigate with Google Maps'),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
