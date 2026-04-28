import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/utils/snackbar_helper.dart';
import 'package:luqma/model/product_model.dart';

class SavedProduct {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String? get _uid => _auth.currentUser?.uid;

  Future<void> toggle(String productId, BuildContext context) async {
    final uid = _uid;
    if (uid == null) {
      AppSnackBar.showError(context, "widgets.Please_login_first".tr());
      return;
    }

    final doc = _db
        .collection('users')
        .doc(uid)
        .collection('saved_products')
        .doc(productId);

    final snapshot = await doc.get();

    if (snapshot.exists) {
      await doc.delete();
      if (context.mounted) {
        AppSnackBar.showSuccess(context, "widgets.Removed_from_favorites".tr());
      }
    } else {
      await doc.set({'savedAt': FieldValue.serverTimestamp()});
      if (context.mounted) {
        AppSnackBar.showSuccess(context, "widgets.Added_to_favorites".tr());
      }
    }
  }

  Stream<bool> isSaved(String productId) {
    final uid = _uid;
    if (uid == null) return Stream.value(false);

    return _db
        .collection('users')
        .doc(uid)
        .collection('saved_products')
        .doc(productId)
        .snapshots()
        .map((doc) => doc.exists);
  }

  Stream<List<String>> getSavedIds() {
    final uid = _uid;
    if (uid == null) return Stream.value([]);

    return _db
        .collection('users')
        .doc(uid)
        .collection('saved_products')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((e) => e.id).toList();
        });
  }

  Stream<List<ProductModel>> getSavedProducts() {
    final uid = _uid;
    if (uid == null) return Stream.value([]);

    return _db.collection('menu').snapshots().map((snapshot) {
      final allProducts =
          snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id;
            return ProductModel.fromMap(data);
          }).toList();

      return allProducts;
    });
  }

  //remove saved product
  Future<void> removeSavedProduct(
    String productId,
    BuildContext context,
  ) async {
    final uid = _uid;
    if (uid == null) return;

    try {
      await _db
          .collection('users')
          .doc(uid)
          .collection('saved_products')
          .doc(productId)
          .delete();

      if (context.mounted) {
        AppSnackBar.showSuccess(context, "widgets.Product_removed".tr());
      }
    } catch (e) {
      if (context.mounted) {
        AppSnackBar.showError(context, "widgets.Failed_to_remove_product".tr());
      }
    }
  }
}
