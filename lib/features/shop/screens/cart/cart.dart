import 'package:ecomerce_app/common/widgets/loaders/animation_loader.dart';
import 'package:ecomerce_app/features/shop/controller/product/cart_controller.dart';
import 'package:ecomerce_app/features/shop/screens/checkout/checkout.dart';
import 'package:ecomerce_app/navigation_menu.dart';
import 'package:ecomerce_app/utils/constants/image_strings.dart';
import 'package:ecomerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import 'widgets/cart_item.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    return Scaffold(
      appBar: TAppBar(
        title: Text('Cart', style: Theme.of(context).textTheme.headlineMedium),
        showBackArrow: true,
      ),
      body: Obx(
        () {
          final emptyWidget = Container(
            height: double.infinity,
            child: Center(
              child: TAnimationLoaderWidget(
                text: 'Whoops! Cart is Empty',
                animation: TImages.addPrductCart,
                showAction: true,
                actionText: 'Let\'s fill it',
                onActionPressed: () => Get.off(() => const NavigationMenu()),
              ),
            ),
          );
          if (controller.cartItems.isEmpty) {
            return emptyWidget;
          } else {
            return const Padding(
              padding: EdgeInsets.all(TSizes.deafaultSpace),
              child: TCartItems(),
            );
          }
        },
      ),
      bottomNavigationBar: controller.cartItems.isEmpty
          ? const SizedBox()
          : Padding(
              padding: const EdgeInsets.all(TSizes.deafaultSpace),
              child: ElevatedButton(
                  onPressed: () => Get.to(() => const CheckoutScreen()),
                  child: Obx(() =>
                      Text('Checkout \$${controller.totalCartPrice.value}'))),
            ),
    );
  }
}
