import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/model/product_model.dart';
import 'package:luqma/services/saved_product.dart';

class ProductSaved extends StatelessWidget {
  const ProductSaved({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.isAvailable,
    required this.productId,
    required this.onTap,
  });
  final String image;
  final String name;
  final double price;
  final String isAvailable;
  final String productId;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final saved = SavedProduct();
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Image.network(image, height: 150, width: double.infinity),
                Positioned(
                  top: 10,
                  right: 10,
                  child: StreamBuilder<List<ProductModel>>(
                    stream: saved.getSavedProducts(),
                    builder: (context, snapshot) {
                      final savedProducts = snapshot.data ?? [];

                      return CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColor.primaryColor,
                        child: IconButton(
                          icon: Icon(
                            savedProducts.contains(productId)
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: AppColor.background,
                          ),
                          onPressed: () {
                            saved.removeSavedProduct(productId, context);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // name
                  Text(
                    name,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // price
                      Text(
                        "${price} ${'saved_page.JOD'.tr()}",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.green[700],
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      // isAvailable
                      Text(
                        isAvailable,
                        style: TextStyle(
                          fontSize: 16,
                          color:
                              isAvailable == "saved_page.Available".tr()
                                  ? Colors.green[700]
                                  : Colors.red[700],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
