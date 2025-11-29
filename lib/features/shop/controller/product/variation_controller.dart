import 'package:ecomerce_app/features/shop/controller/product/cart_controller.dart';
import 'package:ecomerce_app/features/shop/controller/product/images_controller.dart';
import 'package:ecomerce_app/features/shop/models/product_model.dart';
import 'package:ecomerce_app/features/shop/models/product_variationModel.dart';
import 'package:get/get.dart';

class VariationController extends GetxController {
  static VariationController get instance => Get.find();

  /// variables
  RxMap selectedAttribute = {}.obs;
  RxString variationStockStatus = ''.obs;
  Rx<ProductVariationModel> selectedVariation =
      ProductVariationModel.empty().obs;

  /// -- Select Attributes and variations
  void onAttributeSelected(
      ProductModel product, attributeName, attributeValue) {
    // when the attribute is seletcted we will first add that attribute to the selected attributes
    final selectedAttribute = Map<String, dynamic>.from(this.selectedAttribute);
    selectedAttribute[attributeName] = attributeValue;
    this.selectedAttribute[attributeName] = attributeValue;

    final selectedVariation = product.productVariations!.firstWhere(
      (variation) =>
          _isSameAttributeValue(variation.attributeValue, selectedAttribute),
      orElse: () => ProductVariationModel.empty(),
    );

    // show the seletced variation image as main image
    if (selectedVariation.image.isNotEmpty) {
      ImagesController.instance.selectedProductImage.value =
          selectedVariation.image;
    }

    // show selected variation quantity already in the cart
    if (selectedVariation.id.isNotEmpty) {
      final cartController = CartController.instance;
      cartController.productQuantityInCart.value = cartController
          .getVareiationQuantityInCart(product.id, selectedVariation.id);
    }

    // Assign the Selected variation
    this.selectedVariation.value = selectedVariation;

    // update selected product variation status
    getProductVariationStockStatus();
  }

  /// -- Check if selected attributes matches any variation attributes
  bool _isSameAttributeValue(Map<String, dynamic> variationAttributes,
      Map<String, dynamic> selectedAttributes) {
    // if selected attribute contain 3 attribute and other contain 2 then
    if (variationAttributes.length != selectedAttributes.length) return false;

    // if any attribute is diifrent then return. e.g. [Green , Large] x [Green , Small]
    for (final key in variationAttributes.keys) {
      // attribute[key] = value which could be [ Green , small ,cotton] etc.
      if (variationAttributes[key] != selectedAttributes[key]) return false;
    }

    return true;
  }

  /// -- Check Attribute availability / stock in variation
  Set<String?> getAttributeAvilabilityInVariation(
      List<ProductVariationModel> variation, String attributeName) {
    // pass the variation to check which attributeas are available and stock is not 0
    final availableVariationAttribute = variation
        .where((variation) => //check empty / out of stock attribute
            variation.attributeValue[attributeName] != null &&
            variation.attributeValue[attributeName]!.isNotEmpty &&
            variation.stock > 0)
        // fetch all the non-empty attributes of variation
        .map(
          (variation) => variation.attributeValue[attributeName],
        )
        .toSet();

    return availableVariationAttribute;
  }

  String getVariationPrice() {
    return (selectedVariation.value.salePrice > 0
            ? selectedVariation.value.salePrice
            : selectedVariation.value.price)
        .toString();
  }

  /// -- Check Product variation Stock status
  void getProductVariationStockStatus() {
    variationStockStatus.value =
        selectedVariation.value.stock > 0 ? 'In Stock' : 'Out of Stock';
  }

  /// -- Reset Selected Attributes when switching products
  void resetSelectedAttributes() {
    selectedAttribute.clear();
    variationStockStatus.value = '';
    selectedVariation.value = ProductVariationModel.empty();
  }
}
