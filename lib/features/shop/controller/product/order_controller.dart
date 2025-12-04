import 'package:ecomerce_app/common/widgets/success_screen/success_screen.dart';
import 'package:ecomerce_app/data/repositories/authentication/authentication_repository.dart';
import 'package:ecomerce_app/features/personalization/controller/adderess_controller.dart';
import 'package:ecomerce_app/features/personalization/models/order_model.dart';
import 'package:ecomerce_app/features/shop/controller/product/cart_controller.dart';
import 'package:ecomerce_app/features/shop/controller/product/checkout_controller.dart';
import 'package:ecomerce_app/navigation_menu.dart';
import 'package:ecomerce_app/utils/constants/enums.dart';
import 'package:ecomerce_app/utils/constants/image_strings.dart';
import 'package:ecomerce_app/utils/popups/full_screen_loader.dart';
import 'package:ecomerce_app/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/order/order_repository.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();

  // Variables
  final cartController = CartController.instance;
  final addressController = AdderessController.instance;
  final checkoutController = CheckoutController.instance;
  final orderRepository = Get.put(OrderRepository());

  /// Fetch user's order history
  Future<List<OrderModel>> fetchOrdres() async {
    try {
      final userOrders = await orderRepository.fetchUserOrders();
      return userOrders.where((element) => element.userId == AuthenticationRepository.instance.authUser!.uid,).toList();
    } catch (e) {
      TLoaders.warningSnackBar(title: 'Oh Snap!', message: e.toString());
      return [];
    }
  }

  /// Add method for order processing
  void processOrder(double totalAmount) async {
    try {
      // Start loader
      TFullScreenLoader.openLoadingDialog(
          'Processing your order', TImages.pencilDrawing);

      // Get user Authentication id
      final userId = AuthenticationRepository.instance.authUser!.uid;
      if (userId.isEmpty) return;

      // Add Details
      final order = OrderModel(
          id: UniqueKey().toString(),
          userId: userId,
          orderStatus: OrderStatus.pending,
          totalAmount: totalAmount,
          paymentMethod: checkoutController.selectedPaymentMethod.value.name,
          orderDate: DateTime.now(),
          address: addressController.selectedAddress.value,
          deliveryDate: DateTime.now(),
          items: cartController.cartItems.toList());

      // save the order to firestore
      await orderRepository.saveOrders(order, userId);

      // update the cart status
      cartController.clearCart();

      // show success screen
      Get.off(() => SuccessScreen(
          image: TImages.orderComplete,
          title: 'Payment Success!',
          subTitle: 'Your Item will be shipped soon!',
          onPressed: () => Get.offAll(() => const NavigationMenu())));
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
