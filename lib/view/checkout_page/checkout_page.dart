import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_const.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/core/utils/handle_checkout.dart';
import 'package:luqma/core/utils/snackbar_helper.dart';
import 'package:luqma/core/widgets/checkout_widget.dart';
import 'package:luqma/provider/cart_provider.dart';
import 'package:luqma/provider/credit_card_provider.dart';
import 'package:luqma/provider/location_provider.dart';
import 'package:luqma/provider/payment_method_provider.dart';
import 'package:luqma/services/database_service.dart';
import 'package:luqma/view/checkout_page/widgets/custom_appbar.dart';
import 'package:luqma/view/checkout_page/widgets/location_widget.dart';
import 'package:luqma/view/checkout_page/widgets/payment_widget.dart';
import 'package:provider/provider.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  @override
  void initState() {
    super.initState();
    Provider.of<LocationProvider>(context, listen: false).loadCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    final locationProvider = Provider.of<LocationProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    final paymentMethodProvider = Provider.of<PaymentMethodProvider>(context);
    final creditCardProvider = Provider.of<CreditCardProvider>(context);
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: CustomAppbar(),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConst.padding),
          child: SingleChildScrollView(
            child: Column(
              spacing: AppConst.spacing,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColor.primaryColor,
                            foregroundColor: AppColor.white,
                            child: Text("1"),
                          ),
                          Text("checkout.Details".tr(), style: AppTextStyle.subTitle),
                        ],
                      ),
                    ),
                    Expanded(child: Divider(color: AppColor.primaryColor)),
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: AppColor.primaryColor.withAlpha(80),
                          foregroundColor: AppColor.white,
                          child: Text("2"),
                        ),
                        Text("checkout.Payment_Method".tr(), style: AppTextStyle.subTitle),
                      ],
                    ),
                    Expanded(child: Divider(color: AppColor.primaryColor)),
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: AppColor.formLabelTextColor,
                          foregroundColor: AppColor.white,
                          child: Text("3"),
                        ),
                        Text("checkout.Review".tr(), style: AppTextStyle.subTitle),
                      ],
                    ),
                  ],
                ),
                LocationWidget(),
                Divider(color: AppColor.primaryColor, thickness: 1),
                //payment method
                PaymentWidget(),
                Divider(color: AppColor.primaryColor, thickness: 1),
                //order summary
                Column(
                  children: [Text("checkout.Order_Summary".tr(), style: AppTextStyle.appbar)],
                ),

                //promo code
                Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(AppConst.padding),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "checkout.Promo_Code".tr(),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.primaryTextColor,
                        ),
                        borderRadius: BorderRadius.circular(AppConst.padding),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.primaryTextColor,
                        ),
                        borderRadius: BorderRadius.circular(AppConst.padding),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColor.primaryTextColor,
                        ),
                        borderRadius: BorderRadius.circular(AppConst.padding),
                      ),
                      suffix: TextButton(
                        onPressed: () {
                          AppSnackBar.showError(
                            context,
                            "checkout.Promo_Code_Not_Found".tr(),
                          );
                        },
                        child: Text(
                          "checkout.Apply".tr(),
                          style: AppTextStyle.subTitle.copyWith(
                            color: AppColor.primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                CheckoutWidget(
                  buttonText: "checkout.Confirm_Order_Pay".tr(),
                  onTap: () async {
                    final db = DatabaseService();
                    final userId = FirebaseAuth.instance.currentUser!.uid;

                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder:
                          (context) =>
                              const Center(child: CircularProgressIndicator()),
                    );

                    try {
                      bool hasActive = await db.hasActiveOrder(userId);

                      if (mounted) Navigator.pop(context);

                      if (hasActive) {
                        if (mounted) {
                          AppSnackBar.showError(
                            context,
                            "checkout.You_already_have_an_active_order".tr(),
                          );
                        }
                        return;
                      }

                      final userData = await db.getUserData(userId);
                      final username = userData?['username'] ?? '';
                      final phone = userData?['phone'] ?? '';

                      if (paymentMethodProvider.selectedMethod == 1) {
                        await HandleCheckout().executeOrder(
                          context,
                          db,
                          userId,
                          locationProvider,
                          cartProvider,
                          username,
                          phone,
                        );
                      } else if (paymentMethodProvider.selectedMethod == 2) {
                        if (creditCardProvider.formKey.currentState!
                            .validate()) {
                          await HandleCheckout().executeOrder(
                            context,
                            db,
                            userId,
                            locationProvider,
                            cartProvider,
                            username,
                            phone,
                          );
                        } else {
                          AppSnackBar.showError(
                            context,
                            "checkout.Please_fill_all_the_fields".tr(),
                          );
                        }
                      }
                    } catch (e) {
                      if (mounted) Navigator.pop(context);
                      print("Order Error: $e");
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
