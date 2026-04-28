import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_const.dart';
import 'package:luqma/core/utils/snackbar_helper.dart';
import 'package:luqma/model/product_model.dart';
import 'package:luqma/provider/cart_provider.dart';
import 'package:luqma/provider/counter_provider.dart';
import 'package:luqma/view/food_details_page/widgets/button_widget.dart';
import 'package:luqma/view/food_details_page/widgets/counter.dart';
import 'package:luqma/view/food_details_page/widgets/custom_appbar.dart';
import 'package:luqma/view/food_details_page/widgets/special_instructions.dart';
import 'package:provider/provider.dart';

class FoodDetails extends StatelessWidget {
  FoodDetails({super.key});
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as ProductModel;
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: FoodDetailsAppBarWidget(
          title: "food_details.Food_Details".tr(),
          icon: Icons.arrow_back,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.network(
                product.image,
                height: 350,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
              Container(
                padding: EdgeInsets.all(AppConst.padding),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColor.loginTextColor.withValues(alpha: 0.2),
                  ),
                  color: AppColor.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.locale.languageCode == 'ar'
                              ? product.nameAr
                              : product.nameEn,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "${product.price} ${"food_details.JOD".tr()}",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    Divider(),
                    Text(
                      "food_details.Description".tr(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      context.locale.languageCode == 'ar'
                          ? product.descriptionAr
                          : product.descriptionEn,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColor.loginTextColor,
                      ),
                    ),
                    SizedBox(height: AppConst.spacing + 10),
                    Text(
                      "food_details.Category".tr(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "food_details.${product.category}".tr(),
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColor.loginTextColor,
                      ),
                    ),
                    SizedBox(height: AppConst.spacing + 10),
                    Text(
                      'food_details.Special_Instructions'.tr(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SpecialInstructions(controller: controller),
                    SizedBox(height: AppConst.spacing + 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CounterDetails(),
                        ButtonWidget(
                          text:
                              product.isAvailable
                                  ? "food_details.Add_to_Cart".tr()
                                  : "food_details.Out_of_Stock".tr(),
                          onPressed:
                              product.isAvailable
                                  ? () {
                                    final cart = context.read<CartProvider>();
                                    final counter =
                                        context.read<CounterProvider>();
                                    cart.addToCart(
                                      product,
                                      counter.count,
                                      controller.text,
                                    );
                                    AppSnackBar.showSuccess(
                                      context,
                                      "food_details.Added_to_Cart".tr(),
                                    );
                                    counter.reset();
                                    controller.clear();
                                    Navigator.pop(context);
                                  }
                                  : () {
                                    AppSnackBar.showError(
                                      context,
                                      "food_details.out_of_stock".tr(),
                                    );
                                  },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
