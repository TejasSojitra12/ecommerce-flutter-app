import 'package:ecomerce_app/data/repositories/category/category_repository.dart';
import 'package:ecomerce_app/data/repositories/product/product_repository.dart';
import 'package:ecomerce_app/features/shop/models/category_model.dart';
import 'package:ecomerce_app/features/shop/models/product_model.dart';
import 'package:ecomerce_app/utils/popups/loaders.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  static CategoryController get instance => Get.find();

  /// Variables
  final isLoading = false.obs;
  final categoryRepository = Get.put(CategoryRepository());
  RxList<CategoryModel> allCategories = <CategoryModel>[].obs;
  RxList<CategoryModel> featuredCategories = <CategoryModel>[].obs;

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  /// -- Load Category data
  Future<void> fetchCategories() async {
    try {
      // show loader while loading categories
      isLoading.value = true;
      // Fetch categories from the data source( Firebase, api ,etc.)
      final categories = await categoryRepository.getAllCategories();
      // update the categories list
      allCategories.assignAll(categories);
      // Filter featured Categories
      featuredCategories.assignAll(allCategories
          .where(
            (category) => category.isFeatured && category.parentId.isEmpty,
          )
          .take(8)
          .toList());
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      // Remove Loader
      isLoading.value = false;
    }
  }

  /// -- Load selected Category data
  Future<List<CategoryModel>> getSubCategories(String categoryId) async {
    try {
      final subCategories =
          await categoryRepository.getSubCategories(categoryId);
      return subCategories;
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
      return [];
    }
  }

  /// Get Category & Sub-Category Products
  Future<List<ProductModel>> getCategoryProducts(
      {required String categoryId, int limit = 4}) async {
    final products = await ProductRepository.instance
        .getProductForCategory(categoryId: categoryId, limit: limit);

    return products;
  }
}
