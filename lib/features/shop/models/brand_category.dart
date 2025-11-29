import 'package:cloud_firestore/cloud_firestore.dart';

class BrandCategory {
  final String brandId;
  final String categoryId;

  BrandCategory({required this.brandId, required this.categoryId});

  Map<String, dynamic> toJson() {
    return {
      'brandId': brandId,
      'categoryId': categoryId,
    };
  }

  factory BrandCategory.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return BrandCategory(
      brandId: data['brandId'] as String,
      categoryId: data['categoryId'] as String,
    );
  }
}
