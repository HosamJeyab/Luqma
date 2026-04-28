import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/provider/cart_provider.dart';
import 'package:luqma/provider/location_provider.dart';
import 'package:luqma/services/database_service.dart';
import 'package:luqma/core/utils/snackbar_helper.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class HandleCheckout {
  Future<void> executeOrder(
    BuildContext context,
    DatabaseService db,
    String userId,
    LocationProvider lp,
    CartProvider cp,
    String name,
    String phone,
  ) async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.none)) {
      if (context.mounted) {
        AppSnackBar.showNoInternet(context);
      }
      return;
    }

    try {
      await db.addOrderToDatabase(
        context: context,
        userAddress: lp.address ?? '',
        userId: userId,
        cartItems: cp.items,
        total: cp.totalPrice,
        userName: name,
        userPhone: phone,
        orderCounter: await db.getOrderCounter(),
      );

      await cp.checkout();
      cp.items.clear();
      cp.removeFromStorage();

      if (context.mounted) {
        AppSnackBar.showSuccess(
          context,
          "utils.Order_Placed_Successfully".tr(),
        );

        Navigator.pushNamedAndRemoveUntil(
          context,
          '/bottomnavbar',
          (route) => false,
          arguments: 1,
        );
      }
    } catch (e) {
      if (context.mounted) {
        AppSnackBar.showError(
          context,
          "utils.Something_went_wrong_Please_try_again".tr(),
        );
      }
    }
  }
}
