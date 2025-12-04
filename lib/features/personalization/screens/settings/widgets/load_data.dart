import 'package:ecomerce_app/common/widgets/appbar/appbar.dart';
import 'package:ecomerce_app/common/widgets/dummy/dummy_data.dart';
import 'package:ecomerce_app/common/widgets/list_tile/settings_menu_tile.dart';
import 'package:ecomerce_app/common/widgets/texts/section_heading.dart';
import 'package:ecomerce_app/data/repositories/banners/banners_repository.dart';
import 'package:ecomerce_app/data/repositories/brand/brand_repository.dart';
import 'package:ecomerce_app/data/repositories/category/category_repository.dart';
import 'package:ecomerce_app/data/repositories/product/product_repository.dart';
import 'package:ecomerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class LoadData extends StatelessWidget {
  const LoadData({super.key});

  @override
  Widget build(BuildContext context) {
    final category = CategoryRepository.instance;
    final banner = BannerRepository.instance;
    final product = ProductRepository.instance;
    final brand = Get.put(BrandRepository());

    return Scaffold(
      appBar: const TAppBar(
        title: Text('Load Data'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.deafaultSpace),
          child: Column(
            children: [
              TSettingsMenuTile(
                icon: Iconsax.category,
                title: 'Category',
                subTitle: 'Upload Categories',
                trailing: const Icon(Iconsax.arrow_up_1),
                onTap: () {
                  category.uploadDummyData(TDummyData.categories);
                },
              ),
              TSettingsMenuTile(
                icon: Iconsax.image,
                title: 'Banner',
                subTitle: 'Upload Banners',
                trailing: const Icon(Iconsax.arrow_up_1),
                onTap: () {
                  // banner.uploadDummyData(TDummyData.banners);
                },
              ),
              TSettingsMenuTile(
                icon: Iconsax.data,
                title: 'Product',
                subTitle: 'Upload Products',
                trailing: const Icon(Iconsax.arrow_up_1),
                onTap: () {
                  product.uploadDummyData(TDummyData.products);
                },
              ),
              TSettingsMenuTile(
                icon: Iconsax.tick_circle,
                title: 'Brand',
                subTitle: 'Upload Brands',
                trailing: const Icon(Iconsax.arrow_up_1),
                onTap: () {
                  brand.uploadDummyData(TDummyData.brands);
                },
              ),
              const TSectionHeading(
                title: 'Relations',
                showActionButton: false,
              ),
              TSettingsMenuTile(
                icon: Iconsax.add5,
                title: 'Brand Categry',
                subTitle: 'Upload Relation Between Brands and Category',
                trailing: const Icon(Iconsax.arrow_up_1),
                onTap: () {
                  // category.uploadDummyBrandCategory(
                  //     TDummyData.brandCategoryRelations);
                },
              ),
              TSettingsMenuTile(
                icon: Iconsax.add5,
                title: 'Product Categry',
                subTitle: 'Upload Relation Between Product and Category',
                trailing: const Icon(Iconsax.arrow_up_1),
                onTap: () {
                  // category.uploadDummyProductCategory(
                  //     TDummyData.categoryProductRelations);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
