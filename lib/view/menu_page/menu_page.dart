import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/model/product_model.dart' show ProductModel;
import 'package:luqma/provider/menu_provider.dart';
import 'package:luqma/view/menu_page/custom_app_bar.dart';
import 'package:luqma/view/menu_page/widgets/item_card.dart';
import 'package:provider/provider.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      "food_details.All".tr(),
      "food_details.Food".tr(),
      "food_details.Drinks".tr(),
      "food_details.Dessert".tr(),
    ];
    final menuProvider = Provider.of<MenuProvider>(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
          kToolbarHeight + const TabBar(tabs: []).preferredSize.height,
        ),
        child: CustomAppBar(
          tabController: _tabController,
          icon: Icons.home,
          categories: categories,
        ),
      ),

      body: StreamBuilder<List<ProductModel>>(
        stream: menuProvider.getProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError)
            return Center(child: Text("Error: ${snapshot.error}"));
          if (!snapshot.hasData) return const SizedBox();

          final allProducts = snapshot.data!;

          return TabBarView(
            controller: _tabController,
            children:
                categories.asMap().entries.map((entry) {
                  int idx = entry.key;
                  String category = entry.value;
                  final filteredProducts =
                      idx == 0
                          ? allProducts
                          : allProducts.where((p) {
                            List<String> rawCategories = [
                              "All",
                              "Food",
                              "Drinks",
                              "Dessert",
                            ];
                            return p.category == rawCategories[idx];
                          }).toList();

                  if (filteredProducts.isEmpty) {
                    return Center(child: Text("menu_page.no_products".tr()));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(top: 10),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return ItemCard(
                        image: product.image,
                        name:
                            context.locale.languageCode == 'ar'
                                ? product.nameAr
                                : product.nameEn,
                        price: product.price,
                        description:
                            context.locale.languageCode == 'ar'
                                ? product.descriptionAr
                                : product.descriptionEn,
                        isAvailable:
                            product.isAvailable
                                ? "menu_page.Available".tr()
                                : "menu_page.Not_Available".tr(),
                        productId: product.id,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/food_details',
                            arguments: product,
                          );
                        },
                      );
                    },
                  );
                }).toList(),
          );
        },
      ),
    );
  }
}
