import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/core/utils/snackbar_helper.dart';
import 'package:luqma/provider/credit_card_provider.dart';
import 'package:provider/provider.dart';

class CardFormWidget extends StatelessWidget {
  CardFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final creditCardProvider = Provider.of<CreditCardProvider>(context);
    return Form(
      key: creditCardProvider.formKey,
      child: Column(
        children: [
          SizedBox(height: 15),

          TextFormField(
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "checkout.Please_enter_your_card_number".tr();
              }
              return null;
            },
            controller: creditCardProvider.cardNumberController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "checkout.Card_Number".tr(),
              hintText: "checkout.Enter_your_card_number".tr(),
              labelStyle: AppTextStyle.subTitle.copyWith(
                color: AppColor.primaryTextColor,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(color: AppColor.primaryTextColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(color: AppColor.primaryTextColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(color: AppColor.primaryTextColor),
              ),
            ),
          ),

          SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "checkout.Please_enter_your_expiry_date".tr();
                    }
                    return null;
                  },
                  controller: creditCardProvider.expiryDateController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "checkout.Expiry_Date".tr(),
                    hintText: "checkout.MM_YY".tr(),
                    labelStyle: AppTextStyle.subTitle.copyWith(
                      color: AppColor.primaryTextColor,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(color: AppColor.primaryTextColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(color: AppColor.primaryTextColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(color: AppColor.primaryTextColor),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "checkout.Please_enter_your_CVV".tr();
                    }
                    return null;
                  },
                  controller: creditCardProvider.cvvController,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "checkout.CVV".tr(),
                    hintText: "checkout.Enter_your_CVV".tr(),
                    labelStyle: AppTextStyle.subTitle.copyWith(
                      color: AppColor.primaryTextColor,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(color: AppColor.primaryTextColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(color: AppColor.primaryTextColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(color: AppColor.primaryTextColor),
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10),

          TextFormField(
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "checkout.Please_enter_your_card_holder_name".tr();
              }
              return null;
            },
            controller: creditCardProvider.cardHolderNameController,
            decoration: InputDecoration(
              labelText: "checkout.Card_Holder_Name".tr(),
              hintText: "checkout.Enter_your_card_holder_name".tr(),
              labelStyle: AppTextStyle.subTitle.copyWith(
                color: AppColor.primaryTextColor,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(color: AppColor.primaryTextColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(color: AppColor.primaryTextColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(color: AppColor.primaryTextColor),
              ),
            ),
          ),
          CheckboxListTile(
            title: Text("checkout.Save_this_card_for_future_use".tr()),
            value: creditCardProvider.saveCard,
            onChanged: (value) {
              creditCardProvider.setSaveCard(value!);
            },
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                  if (creditCardProvider.isCardAdded) {
                    creditCardProvider.fillControllersFromState();
                    AppSnackBar.showSuccess(
                      context,
                      "checkout.Reload_card_successfully".tr(),
                    );
                  } else {
                    AppSnackBar.showError(context, "checkout.No_card_added".tr());
                  }
                },
                child: Text(
                  "checkout.reload_Card".tr(),
                  style: AppTextStyle.appbar.copyWith(color: AppColor.white),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                  if (creditCardProvider
                      .cardHolderNameController
                      .text
                      .isEmpty) {
                    AppSnackBar.showError(
                      context,
                      "checkout.Please_enter_your_card_holder_name".tr(),
                    );
                    return;
                  }
                  if (creditCardProvider.cardNumberController.text.isEmpty) {
                    AppSnackBar.showError(
                      context,
                      "checkout.Please_enter_your_card_number".tr(),
                    );
                    return;
                  }
                  if (creditCardProvider.expiryDateController.text.isEmpty) {
                    AppSnackBar.showError(
                      context,
                      "checkout.Please_enter_your_expiry_date".tr(),
                    );
                    return;
                  }
                  if (creditCardProvider.cvvController.text.isEmpty) {
                    AppSnackBar.showError(context, "checkout.Please_enter_your_CVV".tr());
                    return;
                  }
                  creditCardProvider.setCardNumber(
                    creditCardProvider.cardNumberController.text,
                  );
                  creditCardProvider.setExpiryDate(
                    creditCardProvider.expiryDateController.text,
                  );
                  creditCardProvider.setCardHolderName(
                    creditCardProvider.cardHolderNameController.text,
                  );
                  creditCardProvider.setCvv(
                    creditCardProvider.cvvController.text,
                  );
                  if (creditCardProvider.saveCard) {
                    creditCardProvider.saveCardToStorage();
                    AppSnackBar.showSuccess(context, "checkout.Card_added_successfully".tr());
                  }
                },
                child: Text(
                  "checkout.Add_Card".tr(),
                  style: AppTextStyle.appbar.copyWith(color: AppColor.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
