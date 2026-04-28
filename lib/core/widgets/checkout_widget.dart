import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_const.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/core/widgets/button.dart';
import 'package:luqma/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class CheckoutWidget extends StatelessWidget {
  const CheckoutWidget({
    super.key,
    required this.onTap,
    required this.buttonText,
  });
  final VoidCallback onTap;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    return Container(
      padding: EdgeInsets.all(AppConst.padding),
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("widgets.Subtotal".tr(), style: AppTextStyle.appbar),
              Text(
                cartProvider.subtotal.toString(),
                style: AppTextStyle.appbar,
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("widgets.Service_Charge".tr(), style: AppTextStyle.appbar),
              Text(
                cartProvider.serviceCharge.toString(),
                style: AppTextStyle.appbar,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("widgets.Delivery".tr(), style: AppTextStyle.appbar),
              Text(
                cartProvider.delivery.toString(),
                style: AppTextStyle.appbar,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("widgets.Total".tr(), style: AppTextStyle.appbar),
              Text(
                cartProvider.totalPrice.toString(),
                style: AppTextStyle.appbar,
              ),
            ],
          ),
          Button<CartProvider>(
            text: buttonText,
            onTap: () => onTap(),
            loadingSelector: (provider) => provider.isLoading,
          ),
        ],
      ),
    );
  }
}
