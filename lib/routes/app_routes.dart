import 'package:ecomerce_app/features/authentication/screens/login/login.dart';
import 'package:ecomerce_app/features/authentication/screens/onboarding/onboarding.dart';
import 'package:ecomerce_app/features/authentication/screens/password_configruation/forget_password.dart';
import 'package:ecomerce_app/features/authentication/screens/signup/signup.dart';
import 'package:ecomerce_app/features/authentication/screens/signup/verify_email.dart';
import 'package:ecomerce_app/features/personalization/screens/address/address.dart';
import 'package:ecomerce_app/features/personalization/screens/profile/profile.dart';
import 'package:ecomerce_app/features/personalization/screens/settings/settings.dart';
import 'package:ecomerce_app/features/shop/screens/cart/cart.dart';
import 'package:ecomerce_app/features/shop/screens/checkout/checkout.dart';
import 'package:ecomerce_app/features/shop/screens/home/home.dart';
import 'package:ecomerce_app/features/shop/screens/order/orders.dart';
import 'package:ecomerce_app/features/shop/screens/product_review/product_review.dart';
import 'package:ecomerce_app/features/shop/screens/store/store.dart';
import 'package:ecomerce_app/features/shop/screens/whishlist/wishlist.dart';
import 'package:ecomerce_app/routes/routes.dart';
import 'package:get/get.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: TRoutes.home, page: () => const HomeScreen()),
    GetPage(name: TRoutes.store, page: () => const StoreScreen()),
    GetPage(name: TRoutes.favorites, page: () => const FavoriteScreen()),
    GetPage(name: TRoutes.settings, page: () => const SettingsScreen()),
    // GetPage(
        // name: TRoutes.productReviews, page: () => const ProductReviewScreen()),
    GetPage(name: TRoutes.order, page: () => const OrderScreen()),
    GetPage(name: TRoutes.checkout, page: () => const CheckoutScreen()),
    GetPage(name: TRoutes.cart, page: () => const CartScreen()),
    GetPage(name: TRoutes.userProfile, page: () => const ProfileScreen()),
    GetPage(name: TRoutes.userAddress, page: () => const UserAddressScreen()),
    GetPage(name: TRoutes.signup, page: () => const SignupScreen()),
    GetPage(name: TRoutes.verifyEmail, page: () => const VerifyEmailScreen()),
    GetPage(name: TRoutes.signIn, page: () => const LoginScreen()),
    GetPage(name: TRoutes.forgetPassword, page: () => const ForgetPassword()),
    GetPage(name: TRoutes.onBoarding, page: () => const OnBoardingScreen()),
  ];
}
