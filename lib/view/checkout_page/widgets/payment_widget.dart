import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/provider/payment_method_provider.dart';
import 'package:luqma/view/checkout_page/widgets/card_form_widget.dart';
import 'package:provider/provider.dart';

class PaymentWidget extends StatelessWidget {
  PaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentMethodProvider = Provider.of<PaymentMethodProvider>(context);
    return Column(
      children: [
        Text("checkout.Payment_Method".tr(), style: AppTextStyle.appbar),
        Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withAlpha(50),
                borderRadius: BorderRadius.circular(18),
              ),
              child: InkWell(
                onTap: () {
                  paymentMethodProvider.setPaymentMethod(1);
                },
                child: ListTile(
                  //payment method
                  leading: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.payments_outlined,
                      color: AppColor.primaryColor,
                    ),
                  ),
                  title: Text("checkout.Cash_on_Delivery".tr(), style: AppTextStyle.appbar),
                  subtitle: Text(
                    "checkout.Pay_with_cash_on_delivery".tr(),
                    style: AppTextStyle.subTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  trailing: Radio(
                    value: 1,
                    groupValue: paymentMethodProvider.selectedMethod,
                    onChanged: (value) {
                      paymentMethodProvider.setPaymentMethod(value!);
                    },
                    activeColor: AppColor.primaryColor,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withAlpha(50),
                borderRadius: BorderRadius.circular(18),
              ),
              child: InkWell(
                onTap: () {
                  paymentMethodProvider.setPaymentMethod(2);
                },
                child: ListTile(
                  //payment method
                  leading: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.credit_card,
                      color: AppColor.primaryColor,
                    ),
                  ),
                  title: Text("checkout.Credit_Card".tr(), style: AppTextStyle.appbar),
                  subtitle: Text(
                    "checkout.Pay_with_credit_card".tr(),
                    style: AppTextStyle.subTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Radio(
                    value: 2,
                    groupValue: paymentMethodProvider.selectedMethod,
                    onChanged: (value) {
                      paymentMethodProvider.setPaymentMethod(value!);
                    },
                    activeColor: AppColor.primaryColor,
                  ),
                ),
              ),
            ),
            if (paymentMethodProvider.selectedMethod == 2) CardFormWidget(),
          ],
        ),
      ],
    );
  }
}
