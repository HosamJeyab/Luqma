import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:luqma/model/cart_model.dart';
import 'package:luqma/provider/payment_method_provider.dart';

class DatabaseService {
  final userId = FirebaseAuth.instance.currentUser!.uid;
  final paymentMethodProvider = PaymentMethodProvider();

  Future<String?> addOrderToDatabase({
    required String userId,
    required List<CartModel> cartItems,
    required double total,
    required String userName,
    required String userPhone,
    required String userAddress,
    required int orderCounter,
    required BuildContext context,
  }) async {
    try {
      final docRef = await FirebaseFirestore.instance.collection('orders').add({
        'userId': userId,
        'userName': userName,
        'userPhone': userPhone,
        'userAddress': userAddress,
        'items':
            cartItems
                .map(
                  (e) => {
                    'productId': e.product.id,
                    'name':
                        context.locale.languageCode == 'ar'
                            ? e.product.nameAr
                            : e.product.nameEn,
                    'price': e.product.price,
                    'quantity': e.quantity,
                    'image': e.product.image,
                  },
                )
                .toList(),
        'total': total,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'isPaid': paymentMethodProvider.selectedMethod == 2 ? true : false,
        'orderCounter': orderCounter,
      });

      await docRef.update({'orderId': docRef.id});

      return docRef.id;
    } catch (e) {
      print("Error adding order: $e");
      return null;
    }
  }

  //get user info
  Future<Map<String, dynamic>?> getUserData(String userId) async {
    final doc =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();

    return doc.data();
  }

  //check if user has active order
  Future<bool> hasActiveOrder(String userId) async {
    final QuerySnapshot activeOrders =
        await FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: userId)
            .where('status', whereIn: ['pending', 'preparing', 'on the way'])
            .limit(1)
            .get();

    return activeOrders.docs.isNotEmpty;
  }

  //get order counter
  Future<int> getOrderCounter() async {
    final QuerySnapshot activeOrders =
        await FirebaseFirestore.instance.collection('orders').get();

    return activeOrders.docs.length + 1;
  }
}
