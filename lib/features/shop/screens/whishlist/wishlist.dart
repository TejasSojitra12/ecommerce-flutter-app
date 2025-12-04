import 'package:ecomerce_app/common/widgets/appbar/appbar.dart';
import 'package:ecomerce_app/common/widgets/icon/t_circular_icon.dart';
import 'package:ecomerce_app/common/widgets/layout/grid_layout.dart';
import 'package:ecomerce_app/common/widgets/loaders/animation_loader.dart';
import 'package:ecomerce_app/common/widgets/loaders/vertical_product_shimmer.dart';
import 'package:ecomerce_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecomerce_app/features/shop/controller/product/favorite_controller.dart';
import 'package:ecomerce_app/features/shop/screens/home/home.dart';
import 'package:ecomerce_app/navigation_menu.dart';
import 'package:ecomerce_app/utils/constants/image_strings.dart';
import 'package:ecomerce_app/utils/constants/sizes.dart';
import 'package:ecomerce_app/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = FavoriteController.instance;
    return Scaffold(
      appBar: TAppBar(
        title: Text(
          'Wishlist',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        // actions: [
        //   TCircularIcon(
        //     icon: Iconsax.add,
        //     onPressed: () => Get.to(
        //       () => const HomeScreen(),
        //     ),
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.deafaultSpace),
          child: Column(
            children: [
              Obx(
                () => FutureBuilder(
                    future: controller.favoriteProducts(),
                    builder: (context, snapshot) {
                      final emptyWidget = TAnimationLoaderWidget(
                        text: 'Whoops! Whislist is Empty....',
                        animation: TImages.pencilDrawing,
                        showAction: true,
                        actionText: 'Let\' add some',
                        onActionPressed: () =>
                            Get.offAll(() => const NavigationMenu()),
                      );
                      const loader = TVerticalProductShimmer(
                        itemCount: 6,
                      );
                      final widget =
                          TCloudHelperFunctions.checkMultiRecordState(
                              snapshot: snapshot,
                              loader: loader,
                              nothingFound: emptyWidget);
                      if (widget != null) return widget;

                      final products = snapshot.data!;
                      return TGridLayout(
                          itemCount: products.length,
                          itemBuilder: (_, index) {
                            return TProductCardVertical(
                              product: products[index],
                            );
                          });
                    }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
