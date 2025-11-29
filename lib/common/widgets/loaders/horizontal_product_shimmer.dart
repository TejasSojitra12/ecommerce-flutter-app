import 'package:ecomerce_app/common/widgets/loaders/shrim_effect.dart';
import 'package:ecomerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class THorizontalProductShimmer extends StatelessWidget {
  const THorizontalProductShimmer({super.key, this.itemCount = 4});
  final int itemCount;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      margin: const EdgeInsets.only(bottom: TSizes.spaceBtwSections),
      child: ListView.separated(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, __) => const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Image
                  TShimmerEffect(height: 120, width: 120),
                  SizedBox(
                    width: TSizes.spaceBtwItems,
                  ),

                  // Text
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: TSizes.spaceBtwItems / 2,
                      ),
                      TShimmerEffect(height: 15, width: 160),
                      SizedBox(
                        height: TSizes.spaceBtwItems / 2,
                      ),
                      TShimmerEffect(height: 15, width: 110),
                      SizedBox(
                        height: TSizes.spaceBtwItems / 2,
                      ),
                      TShimmerEffect(height: 15, width: 80),
                      Spacer(),
                    ],
                  )
                ],
              ),
          separatorBuilder: (context, index) => const SizedBox(
                width: TSizes.spaceBtwItems,
              ),
          itemCount: itemCount),
    );
  }
}
