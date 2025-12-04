// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:ecomerce_app/data/repositories/authentication/authentication_repository.dart';
// import 'package:ecomerce_app/features/personalization/models/order_model.dart';
// import 'package:get/get.dart';
//
// class OrderRepository extends GetxController {
//   static OrderRepository get instance => Get.find();
//
//   final _db = FirebaseFirestore.instance;
//
//   /// Get all order related to current user
//   Future<List<OrderModel>> fetchUserOrders() async {
//     try {
//       final userId = AuthenticationRepository.instance.authUser!.uid;
//       if (userId.isEmpty) {
//         throw 'Unable to find user information. Try again in few minutes.';
//       }
//
//       final result =
//           await _db.collection('Users').doc(userId).collection('Orders').get();
//       return result.docs
//           .map(
//             (e) => OrderModel.fromSnapshot(e),
//           )
//           .toList();
//     } catch (e) {
//       throw 'Something went wrong while fetching Order Information. Try again later';
//     }
//   }
//
//   /// Store new User order
//   Future<void> saveOrders(OrderModel order, String userId) async {
//     try {
//       await _db
//           .collection('Users')
//           .doc(userId)
//           .collection('Orders')
//           .add(order.toJson());
//     } catch (e) {
//       throw 'Something went wrong while saving Order Information. Try again later';
//     }
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomerce_app/data/repositories/authentication/authentication_repository.dart';
import 'package:ecomerce_app/features/personalization/models/order_model.dart';
import 'package:get/get.dart';

class OrderRepository extends GetxController {
  static OrderRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  /// Get all order related to current user
  Future<List<OrderModel>> fetchUserOrders() async {
    try {
      final userId = AuthenticationRepository.instance.authUser!.uid;
      if (userId.isEmpty) {
        throw 'Unable to find user information. Try again in few minutes.';
      }

      final result =
      await _db.collection('Orders').get();
      return result.docs
          .map(
            (e) => OrderModel.fromSnapshot(e),
      )
          .toList();
    } catch (e) {
      throw 'Something went wrong while fetching Order Information. Try again later';
    }
  }

  /// Store new User order
  Future<void> saveOrders(OrderModel order, String userId) async {
    try {
      await _db
          .collection('Orders').doc(order.id).set(order.toJson());
    } catch (e) {
      throw 'Something went wrong while saving Order Information. Try again later';
    }
  }
}
