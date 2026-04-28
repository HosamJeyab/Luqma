import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:luqma/model/product_model.dart';
import 'package:rxdart/rxdart.dart';

class MenuProvider extends ChangeNotifier {
  Stream<List<ProductModel>> getProducts() {
    return FirebaseFirestore.instance.collection('menu').snapshots().map((
      snapshot,
    ) {
      return snapshot.docs.map((e) {
        final data = e.data();
        data['id'] = e.id;
        return ProductModel.fromMap(data);
      }).toList();
    });
  }

  Stream<List<String>> getSavedIds() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('saved_products')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((e) => e.id).toList();
        });
  }

  Stream<List<ProductModel>> getSavedProducts() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final savedProducts = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('saved_products')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((e) => e.id).toList();
        });

    final menuProducts = FirebaseFirestore.instance
        .collection('menu')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((e) {
            final data = e.data();
            data['id'] = e.id;
            return ProductModel.fromMap(data);
          }).toList();
        });

    return Rx.combineLatest2<
      List<String>,
      List<ProductModel>,
      List<ProductModel>
    >(savedProducts, menuProducts, (savedIds, allProducts) {
      return allProducts
          .where((product) => savedIds.contains(product.id))
          .toList();
    });
  }
}
