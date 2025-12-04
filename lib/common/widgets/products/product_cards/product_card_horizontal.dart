import 'package:ecomerce_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:ecomerce_app/common/widgets/image/t_rounded_image.dart';
import 'package:ecomerce_app/common/widgets/products/product_cards/product_card_add_to_cart_button.dart';
import 'package:ecomerce_app/common/widgets/texts/brand_title_with_verified_icon.dart';
import 'package:ecomerce_app/common/widgets/texts/product_price_text.dart';
import 'package:ecomerce_app/common/widgets/texts/product_title_text.dart';
import 'package:ecomerce_app/features/shop/models/product_model.dart';
import 'package:ecomerce_app/utils/constants/colors.dart';
import 'package:ecomerce_app/utils/constants/sizes.dart';
import 'package:ecomerce_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../features/shop/controller/product/product_controller.dart';
import '../../../../features/shop/screens/product_detail/product_deatil.dart';
import '../../../../utils/constants/enums.dart';
import '../favorite_icon/favorite_icon.dart';

class TProductCardHorizontal extends StatelessWidget {
  const TProductCardHorizontal({super.key, required this.product});
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final salePercentage = controller.calculateDiscountPercentage(
        product.price, product.salePrice);
    final dark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: ()=>Get.to(()=>TProductDetailScreen(product: product)),
      child: Container(
        width: 310,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(TSizes.productImageRadius),
            color: dark ? TColors.darkerGrey : TColors.softGrey),
        child: Row(
          children: [
            /// Thumbnail
            TCircularContainer(
              height: 120,
              padding: const EdgeInsets.all(TSizes.sm),
              backgroundColor: dark ? TColors.dark : TColors.white,
              child: Stack(
                children: [
                  /// Iamge
                  SizedBox(
                    height: 120,
                    width: 120,
                    child: TRoundedImage(
                      imageUrl: product.thumbnail,
                      applyImageRadius: true,
                      isNetWorkIamge: true,
                      backgroundcolor: dark ? TColors.dark : TColors.white,
                    ),
                  ),

                  /// Sale tag
                  if (salePercentage != null)
                    Positioned(
                      top: 3,
                      child: TCircularContainer(
                        radius: TSizes.sm,
                        backgroundColor: TColors.secondary.withOpacity(0.8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: TSizes.sm, vertical: TSizes.xs),
                        child: Text(
                          '$salePercentage%',
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge!
                              .apply(color: TColors.black),
                        ),
                      ),
                    ),

                  /// -- Favorite Icon Button
                  Positioned(
                      top: 0,
                      right: 0,
                      child: TFavoriteIcon(
                        productId: product.id,
                      ))
                ],
              ),
            ),

            /// Details
            SizedBox(
              width: 172,
              child: Padding(
                padding: const EdgeInsets.only(top: TSizes.sm, left: TSizes.sm),
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TProductTitleText(
                          title: product.title,
                          smallSize: true,
                        ),
                        const SizedBox(
                          height: TSizes.spaceBtwItems / 2,
                        ),
                        TBrandTitleWithVerifiedIcon(title: product.brand!.name)
                      ],
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Column(
                            children: [
                              if (product.productType ==
                                      ProductType.single.toString() &&
                                  product.salePrice > 0)
                                Padding(
                                    padding:
                                        const EdgeInsets.only(left: TSizes.sm),
                                    child: Text(
                                      product.price.toString(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .apply(
                                              decoration:
                                                  TextDecoration.lineThrough),
                                    )),
                              Padding(
                                padding: const EdgeInsets.only(left: TSizes.sm),
                                child: TProductPriceText(
                                  price: controller.getProductPrice(product),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Container(
                        //   decoration: const BoxDecoration(
                        //       color: TColors.dark,
                        //       borderRadius: BorderRadius.only(
                        //           topLeft: Radius.circular(TSizes.cardRadiusMd),
                        //           bottomRight: Radius.circular(
                        //               TSizes.productImageRadius))),
                        //   child: const SizedBox(
                        //     height: TSizes.iconLg * 1.2,
                        //     width: TSizes.iconLg * 1.2,
                        //     child: Center(
                        //       child: Icon(
                        //         Iconsax.add,
                        //         color: TColors.white,
                        //       ),
                        //     ),
                        //   ),
                        // )
                        ProductCardAddToCartButton(
                          product: product,
                        )
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
