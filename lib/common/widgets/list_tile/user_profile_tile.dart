import 'package:ecomerce_app/common/widgets/loaders/shrim_effect.dart';
import 'package:ecomerce_app/features/personalization/controller/profile/change_name_controller.dart';
import 'package:ecomerce_app/features/personalization/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../image/t_circular_image.dart';

class TUserProfileTile extends StatelessWidget {
  const TUserProfileTile({
    super.key,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    final changeController = Get.put(ChangeNameController());
    return ListTile(
      leading: Obx(
        () {
          final networkImage = controller.user.value.profilePicture;
          final image = networkImage.isNotEmpty ? networkImage : TImages.user;
          return controller.imageUpload.value
              ? const TShimmerEffect(
                  height: 50,
                  width: 50,
                  radius: 100,
                )
              : TCircularImage(
                  image: image,
                  isNetworkImage: networkImage.isNotEmpty,
                  height: 50,
                  width: 50,
                  padding: 0,
                );
        },
      ),
      title: Obx(
        () {
          return changeController.updateName.value
              ? const TShimmerEffect(height: 15, width: 30)
              : Text(
                  controller.user.value.fullName,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .apply(color: TColors.white),
                );
        },
      ),
      subtitle: Text(
        controller.user.value.email,
        style:
            Theme.of(context).textTheme.bodyMedium!.apply(color: TColors.white),
      ),
      trailing: IconButton(
          onPressed: onTap,
          icon: const Icon(
            Iconsax.edit,
            color: TColors.white,
          )),
    );
  }
}
