import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecomerce_app/common/widgets/loaders/shrim_effect.dart';
import 'package:ecomerce_app/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/custom_shapes/containers/circular_container.dart';
import '../../../../../common/widgets/image/t_rounded_image.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../controller/banner_controller.dart';

class TPromoSlider extends StatelessWidget {
  const TPromoSlider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bannerController = Get.put(BannerController());
    return Obx(
      () {
        if (bannerController.isLoading.value) {
          return const TShimmerEffect(height: 190, width: double.infinity);
        }

        if (bannerController.banners.isEmpty) {
          return const Center(
            child: Text('No Data Found'),
          );
        }
        return Column(
          children: [
            CarouselSlider(
              options: CarouselOptions(
                viewportFraction: 1,
                onPageChanged: (index, _) =>
                    bannerController.updatePageIndecator(index),
              ),
              items: bannerController.banners
                  .map((banner) => TRoundedImage(
                        imageUrl: banner.imageUrl,
                        isNetWorkIamge: true,
                        onpPressed: () => Get.toNamed(banner.targetScreen),
                        height: 158,
                        width: double.infinity,
                      ))
                  .toList(),
            ),
            const SizedBox(
              height: TSizes.spaceBtwItems,
            ),
            Center(
              child: Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < bannerController.banners.length; i++)
                      TCircularContainer(
                        width: 20,
                        height: 4,
                        backgroundColor:
                            bannerController.cursousalCurrentIndex.value == i
                                ? TColors.primary
                                : TColors.grey,
                        margin: const EdgeInsets.only(right: 10),
                      ),
                  ],
                ),
              ),
            )
          ],
        );
      },
    );
  }
}
