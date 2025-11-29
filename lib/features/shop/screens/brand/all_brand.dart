import 'package:ecomerce_app/common/widgets/appbar/appbar.dart';
import 'package:ecomerce_app/common/widgets/brands/brand_card.dart';
import 'package:ecomerce_app/common/widgets/layout/grid_layout.dart';
import 'package:ecomerce_app/common/widgets/texts/section_heading.dart';
import 'package:ecomerce_app/features/shop/controller/product/brand_controller.dart';
import 'package:ecomerce_app/features/shop/screens/brand/brand_products.dart';
import 'package:ecomerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/loaders/brand_shimmer.dart';

class AllBrands extends StatelessWidget {
  const AllBrands({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BrandController.instance;
    return Scaffold(
      appBar: const TAppBar(
        title: Text('Brand'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.deafaultSpace),
          child: Column(
            children: [
              /// -- Heading
              const TSectionHeading(
                title: 'Brands',
                showActionButton: false,
              ),
              const SizedBox(
                height: TSizes.spaceBtwItems,
              ),

              /// -- Brands
              Obx(
                () {
                  if (controller.isLoading.value) {
                    return const TBrandShimmer();
                  }

                  if (controller.allBrands.isEmpty) {
                    return Center(
                        child: Text(
                      'No Data Found!',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .apply(color: Colors.white),
                    ));
                  }
                  return TGridLayout(
                    itemCount: controller.allBrands.length,
                    mainAxisExtends: 80,
                    itemBuilder: (_, index) {
                      final brand = controller.allBrands[index];
                      return TBrandCard(
                        onTap: () => Get.to(() => BrandProducts(
                              brand: brand,
                            )),
                        showBorder: true,
                        brand: brand,
                      );
                    },
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
