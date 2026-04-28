import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/widgets/appbar.dart';
import 'package:luqma/model/product_model.dart';
import 'package:luqma/provider/menu_provider.dart';
import 'package:luqma/view/menu_page/widgets/item_card.dart';
import 'package:provider/provider.dart';

class Saved extends StatelessWidget {
  const Saved({super.key});

  @override
  Widget build(BuildContext context) {
    final menuProvider = Provider.of<MenuProvider>(context);
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          title: "saved_page.Saved".tr(),
          icon: Icons.favorite,
        ),
      ),
      body: StreamBuilder<List<ProductModel>>(
        stream: menuProvider.getSavedProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text("saved_page.Error:".tr() + " ${snapshot.error}"),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("saved_page.No_products".tr()));
          }

          final products = snapshot.data ?? [];

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ItemCard(
                image: products[index].image,
                name:
                    context.locale.languageCode == 'ar'
                        ? products[index].nameAr
                        : products[index].nameEn,
                price: products[index].price,
                description:
                    context.locale.languageCode == 'ar'
                        ? products[index].descriptionAr
                        : products[index].descriptionEn,
                isAvailable:
                    products[index].isAvailable
                        ? "saved_page.Available".tr()
                        : "saved_page.Out_of_stock".tr(),
                productId: products[index].id,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/food_details',
                    arguments: products[index],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
