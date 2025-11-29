import 'package:ecomerce_app/common/widgets/layout/grid_layout.dart';
import 'package:ecomerce_app/common/widgets/loaders/shrim_effect.dart';
import 'package:ecomerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class TVerticalProductShimmer extends StatelessWidget {
  const TVerticalProductShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return TGridLayout(
      itemCount: itemCount,
      itemBuilder: (_, __) {
        return const SizedBox(
          width: 180,
          child: Column(
            children: [
              // Image
              TShimmerEffect(height: 180, width: 180),
              SizedBox(
                height: TSizes.spaceBtwItems,
              ),

              // Text
              TShimmerEffect(height: 15, width: 160),
              SizedBox(
                height: TSizes.spaceBtwItems / 2,
              ),
              TShimmerEffect(height: 15, width: 110),
            ],
          ),
        );
      },
    );
  }
}
