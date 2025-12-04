import 'package:ecomerce_app/data/repositories/product/product_repository.dart';
import 'package:ecomerce_app/features/shop/controller/product/product_controller.dart';
import 'package:ecomerce_app/features/shop/models/product_model.dart';
import 'package:ecomerce_app/features/shop/screens/product_detail/product_deatil.dart';
import 'package:ecomerce_app/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../utils/helpers/helper_functions.dart';

class TSearchContainer extends StatelessWidget {
  const TSearchContainer({
    super.key,
    required this.text,
    this.icon = Iconsax.search_normal,
    this.showBackground = true,
    this.showBorder = true,
    this.onTap,
    this.enableProductSearch = false,
    this.padding = const EdgeInsets.symmetric(horizontal: TSizes.deafaultSpace),
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;
  final bool enableProductSearch;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () async {
        // If a custom tap handler is provided, use it.
        if (onTap != null) {
          onTap!();
          return;
        }

        // Built-in product search behaviour.
        if (enableProductSearch) {
          await showSearch<ProductModel?>(
            context: context,
            delegate: _ProductSearchDelegate(),
          );
        }
      },
      child: Padding(
        padding: padding,
        child: Container(
          width: TDeviceUtility.getScreenWidth(context),
          padding: const EdgeInsets.all(TSizes.md),
          decoration: BoxDecoration(
              color: showBackground
                  ? dark
                      ? TColors.dark
                      : TColors.light
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(TSizes.cardRadiusLg),
              border: showBorder ? Border.all(color: TColors.grey) : null),
          child: Row(
            children: [
              Icon(
                icon,
                color: TColors.darkerGrey,
              ),
              const SizedBox(
                width: TSizes.spaceBtwItems,
              ),
              Text(
                text,
                style: Theme.of(context).textTheme.bodySmall,
              )
            ],
          ),
        ),
      ),
    );
  }
}

/// SearchDelegate implementation for searching in the currently fetched products.
class _ProductSearchDelegate extends SearchDelegate<ProductModel?> {
  final ProductController _productController = ProductController.instance;
  final ProductRepository _productRepository = ProductRepository.instance;

  @override
  String? get searchFieldLabel => 'Search products';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildResultsList(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildResultsList(context, isSuggestion: true);
  }

  Widget _buildResultsList(BuildContext context, {bool isSuggestion = false}) {
    final products = _productController.fetchedProducts;

    if (products.isEmpty) {
      return const Center(child: Text('No products loaded yet'));
    }

    final trimmedQuery = query.trim().toLowerCase();

    final filtered = trimmedQuery.isEmpty
        ? products
        : products
            .where((p) =>
                  p.title.toLowerCase().contains(trimmedQuery) ||
                  (p.brand?.name.toLowerCase().contains(trimmedQuery) ?? false),
                )
            .toList();

    // If nothing found in locally fetched products and there is a query,
    // fallback to searching in Firestore via ProductRepository.
    if (filtered.isEmpty && trimmedQuery.isNotEmpty) {
      return FutureBuilder<List<ProductModel>>(
        future: _productRepository.searchProductsByTitle(trimmedQuery),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error searching products',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            );
          }

          final remoteResults = snapshot.data ?? [];
          if (remoteResults.isEmpty) {
            return const Center(child: Text('No matching products'));
          }

          return _buildProductListView(context, remoteResults);
        },
      );
    }

    return _buildProductListView(context, filtered);
  }

  Widget _buildProductListView(
      BuildContext context, List<ProductModel> products) {
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];

        return ListTile(
          // leading: CircleAvatar(
          //   backgroundColor: TColors.light,
          //   backgroundImage:
          //       product.thumbnail.isNotEmpty ? NetworkImage(product.thumbnail) : null,
          //   child: product.thumbnail.isEmpty
          //       ? const Icon(Iconsax.box)
          //       : null,
          // ),
          title: Text(product.title),
          subtitle: product.brand != null ? Text(product.brand!.name) : null,
          onTap: () {
            close(context, product);
            Get.to(() => TProductDetailScreen(product: product));
          },
        );
      },
    );
  }
}
