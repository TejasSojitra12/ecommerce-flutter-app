import 'package:ecomerce_app/common/widgets/layout/grid_layout.dart';
import 'package:ecomerce_app/common/widgets/loaders/shrim_effect.dart';
import 'package:flutter/material.dart';

class TBrandShimmer extends StatelessWidget {
  const TBrandShimmer({super.key, this.itemCount = 4});
  final int itemCount;
  @override
  Widget build(BuildContext context) {
    return TGridLayout(
      itemCount: itemCount,
      itemBuilder: (_, __) => const TShimmerEffect(height: 80, width: 300),
      mainAxisExtends: 80,
    );
  }
}
