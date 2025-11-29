import 'package:ecomerce_app/features/shop/controller/product/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/products/cart/add_remove_button.dart';
import '../../../../../common/widgets/products/cart/cart_item.dart';
import '../../../../../common/widgets/texts/product_price_text.dart';
import '../../../../../utils/constants/sizes.dart';

class TCartItems extends StatelessWidget {
  const TCartItems({
    super.key,
    this.showAddRemoveButtons = true,
  });

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    return Obx(
      () {
        return ListView.separated(
          shrinkWrap: true,
          separatorBuilder: (_, __) => const SizedBox(
            height: TSizes.spaceBtwSections,
          ),
          itemCount: controller.cartItems.length,
          itemBuilder: (_, index) => Obx(
            () {
              final item = controller.cartItems[index];
              return Column(
                children: [
                  TCartItem(
                    cartItem: item,
                  ),
                  if (showAddRemoveButtons)
                    const SizedBox(
                      height: TSizes.spaceBtwItems,
                    ),

                  /// -- Add, Remove Button with Total Price

                  if (showAddRemoveButtons)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const SizedBox(
                              width: 70,
                            ),

                            /// Add and Remove Button
                            TProductQuantityWithAddRemoveButton(
                              quantity: item.quantity,
                              add: () => controller.addOneToCart(item),
                              remove: () => controller.removeOneFromCart(item),
                            ),
                          ],
                        ),
                        TProductPriceText(
                            price: (item.price * item.quantity)
                                .toStringAsFixed(1)),
                      ],
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
