import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/core/widgets/checkout_widget.dart';
import 'package:luqma/provider/cart_provider.dart';
import 'package:luqma/view/cart/widgets/custom_appbar.dart';
import 'package:luqma/view/cart/widgets/counter.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: CustomAppbar(),
      ),
      body:
          cartProvider.items.isEmpty
              ? Center(
                child: Text(
                  "cart.Cart_is_empty".tr(),
                  style: AppTextStyle.appbar,
                ),
              )
              : SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            Text(
                              "cart.Order_Summary".tr(),
                              style: AppTextStyle.appbar,
                            ),
                            Text(
                              'cart.Review_your_items_before_checking_out'.tr(),
                              style: AppTextStyle.subTitle,
                            ),
                            Divider(color: AppColor.loginTextColor),
                            Expanded(
                              child: ListView.separated(
                                separatorBuilder:
                                    (context, index) =>
                                        Divider(color: AppColor.loginTextColor),
                                itemCount: cartProvider.items.length,
                                itemBuilder: (context, index) {
                                  final item = cartProvider.items[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8.0,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          child: Image.network(
                                            item.product.image,
                                            height: 80,
                                            width: 80,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    context
                                                                .locale
                                                                .languageCode ==
                                                            'ar'
                                                        ? item.product.nameAr
                                                        : item.product.nameEn,
                                                    style: AppTextStyle.appbar
                                                        .copyWith(fontSize: 16),
                                                  ),
                                                  IconButton(
                                                    onPressed: () {
                                                      cartProvider
                                                          .removeFromCart(item);
                                                    },
                                                    icon: const Icon(
                                                      Icons.delete_outline,
                                                      color: Colors.red,
                                                    ),
                                                    constraints:
                                                        const BoxConstraints(),
                                                    padding: EdgeInsets.zero,
                                                  ),
                                                ],
                                              ),
                                              if (item.note.isNotEmpty)
                                                Text(
                                                  item.note,
                                                  style: AppTextStyle.subTitle
                                                      .copyWith(fontSize: 12),
                                                ),

                                              const SizedBox(height: 8),

                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "${'cart.JOD'.tr()} ${item.product.price}",
                                                    style: TextStyle(
                                                      color:
                                                          AppColor.primaryColor,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 15,
                                                    ),
                                                  ),

                                                  Transform.scale(
                                                    scale: 0.8,
                                                    child: CounterWidget(
                                                      count: item.quantity,
                                                      onIncrement: () {
                                                        cartProvider
                                                            .updateQuantity(
                                                              item,
                                                              item.quantity + 1,
                                                            );
                                                      },
                                                      onDecrement: () {
                                                        cartProvider
                                                            .updateQuantity(
                                                              item,
                                                              item.quantity - 1,
                                                            );
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    CheckoutWidget(
                      buttonText: "cart.Checkout".tr(),
                      onTap: () async {
                        if (cartProvider.items.isNotEmpty) {
                          await cartProvider.checkout();

                          if (context.mounted) {
                            Navigator.pushNamed(context, '/checkout');
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
    );
  }
}
