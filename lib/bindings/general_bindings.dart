import 'package:ecomerce_app/features/personalization/controller/adderess_controller.dart';
import 'package:ecomerce_app/features/shop/controller/product/checkout_controller.dart';
import 'package:ecomerce_app/features/shop/controller/product/variation_controller.dart';
import 'package:ecomerce_app/utils/helpers/network_manager.dart';
import 'package:get/get.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
    Get.put(VariationController());
    Get.put(AdderessController());
    Get.put(CheckoutController());
  }
}
