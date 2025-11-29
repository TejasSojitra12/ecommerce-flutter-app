import 'package:ecomerce_app/utils/constants/colors.dart';
import 'package:ecomerce_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class TCircularLoader extends StatelessWidget {
  const TCircularLoader({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Center(
      child: CircularProgressIndicator(
        backgroundColor: TColors.primary,
        color: dark ? TColors.dark : TColors.white,
      ),
    );
  }
}
