import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../loaders/shrim_effect.dart';

class TRoundedImage extends StatelessWidget {
  const TRoundedImage({
    super.key,
    this.border,
    this.padding,
    this.onpPressed,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.isNetWorkIamge = false,
    this.borderRadius = TSizes.md,
    this.applyImageRadius = true,
    this.backgroundcolor = TColors.light,
  });

  final double? height, width;
  final double borderRadius;
  final String imageUrl;
  final bool applyImageRadius;
  final BoxBorder? border;
  final Color backgroundcolor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetWorkIamge;
  final VoidCallback? onpPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpPressed,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          color: backgroundcolor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ClipRRect(
          borderRadius: applyImageRadius
              ? BorderRadius.circular(borderRadius)
              : BorderRadius.zero,
          child: isNetWorkIamge
              ? CachedNetworkImage(
                  fit: fit,
                  imageUrl: imageUrl,
                  width: width,
                  height: height,
                  progressIndicatorBuilder: (context, url, downloadProgress) =>
                      TShimmerEffect(
                    height: height ?? 158,
                    width: width ?? double.infinity,
                    radius: borderRadius,
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                )
              : Image(
                  fit: fit,
                  image: AssetImage(imageUrl),
                ),
        ),
      ),
    );
  }
}
