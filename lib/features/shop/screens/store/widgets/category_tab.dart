import 'package:ecomerce_app/common/widgets/layout/grid_layout.dart';
import 'package:ecomerce_app/common/widgets/loaders/vertical_product_shimmer.dart';
import 'package:ecomerce_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecomerce_app/common/widgets/texts/section_heading.dart';
import 'package:ecomerce_app/features/shop/controller/category_controller.dart';
import 'package:ecomerce_app/features/shop/models/category_model.dart';
import 'package:ecomerce_app/features/shop/screens/all_products/all_products.dart';
import 'package:ecomerce_app/features/shop/screens/store/widgets/category_brands.dart';
import 'package:ecomerce_app/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/constants/sizes.dart';

class TCategoryTab extends StatelessWidget {
  const TCategoryTab({super.key, required this.category});
  final CategoryModel category;
  @override
  Widget build(BuildContext context) {
    final controller = CategoryController.instance;
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(TSizes.deafaultSpace),
          child: Column(
            children: [
              /// -- Barnds
              CategoryBrands(category: category),
              const SizedBox(
                height: TSizes.spaceBtwItems,
              ),

              /// -- Products
              FutureBuilder(
                  future:
                      controller.getCategoryProducts(categoryId: category.id),
                  builder: (context, snapshot) {
                    final response =
                        TCloudHelperFunctions.checkMultiRecordState(
                            snapshot: snapshot,
                            loader: const TVerticalProductShimmer());
                    if (response != null) return response;

                    final products = snapshot.data!;
                    return Column(
                      children: [
                        TSectionHeading(
                          title: 'You might like',
                          onPressed: () => Get.to(() => AllProducts(
                                title: category.name,
                                futureMethod: controller.getCategoryProducts(
                                    categoryId: category.id, limit: -1),
                              )),
                        ),
                        const SizedBox(
                          height: TSizes.spaceBtwItems,
                        ),
                        TGridLayout(
                            itemCount: products.length,
                            itemBuilder: (_, index) {
                              return TProductCardVertical(
                                product: products[index],
                              );
                            })
                      ],
                    );
                  }),
            ],
          ),
        ),
      ],
    );
  }
}
