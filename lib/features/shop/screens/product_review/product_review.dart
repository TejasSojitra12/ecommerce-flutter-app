import 'package:ecomerce_app/common/widgets/appbar/appbar.dart';
import 'package:ecomerce_app/common/widgets/products/rating/rating_indicator.dart';
import 'package:ecomerce_app/features/shop/controller/product/review_controller.dart';
import 'package:ecomerce_app/features/shop/models/product_model.dart';
import 'package:ecomerce_app/features/shop/models/review_model.dart';
import 'package:ecomerce_app/features/shop/screens/product_review/widgets/user_review_card.dart';
import 'package:ecomerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../../common/widgets/products/rating/rating_indicator.dart';
import 'widgets/rating_progress_indicator.dart';

class ProductReviewScreen extends StatelessWidget {
  const ProductReviewScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReviewController(productId: product.id));

    return Scaffold(
      appBar: const TAppBar(
        title: Text('Reviews & Ratings'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.deafaultSpace),
          child: Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                    'Ratings and reviews are verified and are from people who use the same type of device that you use.'),
                const SizedBox(
                  height: TSizes.spaceBtwItems,
                ),

                /// -- Overall product Rating
                TOverallProductRating(
                  averageRating: controller.averageRating.value,
                  totalReviews: controller.totalReviews.value,
                  ratingCounts: controller.ratingCounts.map(
                    (key, value) => MapEntry(key, value.value),
                  ),
                ),
                const SizedBox(height: TSizes.spaceBtwItems),
                TRatingBarIndicator(
                  rating: controller.averageRating.value,
                ),
                const SizedBox(
                  height: TSizes.spaceBtwSections,
                ),

                /// -- Review form (only if user has not reviewed yet)
                if (!controller.userHasReviewed.value) ...[
                  Text(
                    'Write a review',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  RatingBar.builder(
                    initialRating: controller.userRating.value,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemPadding:
                        const EdgeInsets.symmetric(horizontal: 2.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (value) =>
                        controller.userRating.value = value,
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  TextField(
                    controller: controller.commentController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Share your experience',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : () => controller.submitReview(),
                      child: controller.isLoading.value
                          ? const CircularProgressIndicator()
                          : const Text('Submit review'),
                    ),
                  ),
                  const SizedBox(height: TSizes.spaceBtwSections),
                ],

                /// User Review List
                if (controller.reviews.isEmpty)
                  const Center(
                    child: Text('No reviews yet. Be the first to review!'),
                  )
                else
                  ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.reviews.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: TSizes.spaceBtwSections),
                    itemBuilder: (context, index) {
                      final ReviewModel review = controller.reviews[index];
                      final isCurrentUser =
                          review.userId == controller.currentUserId;
                      return UserReviewCard(
                        review: review,
                        isCurrentUser: isCurrentUser,
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
