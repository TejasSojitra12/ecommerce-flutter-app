import 'package:ecomerce_app/features/shop/controller/product/review_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';

class TRatingAndShare extends StatelessWidget {
  const TRatingAndShare({
    super.key,
    required this.productId,
  });

  final String productId;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReviewController(productId: productId));

    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Rating
          Row(
            children: [
              const Icon(
                Iconsax.star5,
                size: 24,
                color: Colors.amber,
              ),
              const SizedBox(
                width: TSizes.spaceBtwItems / 2,
              ),
              Text.rich(TextSpan(children: [
                TextSpan(
                    text: controller.averageRating.value
                        .toStringAsFixed(1),
                    style: Theme.of(context).textTheme.bodyLarge),
                TextSpan(text: ' (${controller.totalReviews.value})'),
              ]))
            ],
          ),

          /// Share Button
          IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.share,
                size: TSizes.iconMd,
              ))
        ],
      ),
    );
  }
}
