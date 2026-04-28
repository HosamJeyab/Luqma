import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/widgets/appbar.dart';
import 'package:luqma/services/database_service.dart';
import 'package:luqma/view/orders_page/widgets/steps.dart';

class Orders extends StatelessWidget {
  const Orders({super.key});
  String getEstimatedTime(Timestamp? createdAt) {
    if (createdAt == null) return "--:--";
    DateTime orderTime = createdAt.toDate();
    DateTime estimated = orderTime.add(const Duration(minutes: 30));
    return DateFormat('hh:mm a').format(estimated);
  }

  @override
  Widget build(BuildContext context) {
    final String userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          title: "order_page.Order_Tracking".tr(),
          icon: Icons.location_on,
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream:
            FirebaseFirestore.instance
                .collection('orders')
                .where('userId', isEqualTo: userId)
                .orderBy('createdAt', descending: true)
                .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.data!.docs.isEmpty) {
            return Center(child: Text("order_page.No_orders_yet".tr()));
          }

          final allOrders = snapshot.data!.docs;
          final latestOrder = allOrders.first.data() as Map<String, dynamic>;

          String status = latestOrder['status'] ?? 'pending';
          Timestamp? createdAt = latestOrder['createdAt'] as Timestamp?;
          String orderTime =
              createdAt != null
                  ? DateFormat(
                    'hh:mm a',
                    context.locale.toString(),
                  ).format(createdAt.toDate())
                  : "--:--";

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child:
                            status ==
                                    'rejected' // إضافة شرط الرفض
                                ? Column(
                                  children: [
                                    const Icon(
                                      Icons.cancel,
                                      color: Colors.red,
                                      size: 60,
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      "order_page.Order_Rejected".tr(),
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
                                      ),
                                    ),
                                    Text(
                                      "order_page.Rejected_Message"
                                          .tr(), // "نعتذر، المطعم غير قادر على قبول الطلب"
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                )
                                : status == 'order_page.completed'.tr()
                                ? Container(
                                  alignment: Alignment.center,
                                  // كرت "تم توصيل الطلب بنجاح"
                                  child: Text(
                                    "order_page.Order_Delivered".tr(),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                                : Column(
                                  children: [
                                    Text(
                                      "order_page.Estimated_Delivery".tr(),
                                      style: TextStyle(
                                        color: Colors.redAccent,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      getEstimatedTime(createdAt),
                                      style: TextStyle(
                                        fontSize: 40,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "order_page.Arriving_in_approx_15_30_mins"
                                          .tr(),
                                      style: TextStyle(
                                        color: Colors.grey.shade500,
                                      ),
                                    ),
                                  ],
                                ),
                      ),
                      const SizedBox(height: 30),
                      if (status == 'rejected') ...[
                        Center(
                          child: Container(
                            margin: const EdgeInsets.only(top: 10),
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(
                                0.05,
                              ), // خلفية حمراء خفيفة جداً
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Colors.red.withOpacity(0.2),
                              ), // إطار خفيف
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      color: Colors.red.shade400,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      "order_page.Reason_for_rejection"
                                          .tr(), // "سبب الرفض"
                                      style: TextStyle(
                                        color: Colors.red.shade400,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  latestOrder['reason'] ??
                                      "order_page.No_reason_provided".tr(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey.shade800,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ] else ...[
                        step(
                          title: "order_page.Order_Placed".tr(),
                          subtitle:
                              "$orderTime " +
                              "order_page.We've_received_your_order".tr(),
                          isActive: true,
                          isLast: false,
                          icon: Icons.check,
                        ),
                        step(
                          title: "order_page.Preparing".tr(),
                          subtitle:
                              "order_page.The_kitchen_is_working_its_magic"
                                  .tr(),
                          isActive: [
                            'preparing',
                            'ready',
                            'completed',
                          ].contains(status),
                          isLast: false,
                          icon: Icons.restaurant,
                        ),
                        step(
                          title: "order_page.On_the_way".tr(),
                          subtitle: "order_page.Heading_to_your_location".tr(),
                          isActive: ['ready', 'completed'].contains(status),
                          isLast: false,
                          icon: Icons.delivery_dining,
                        ),
                        step(
                          title: "order_page.Completed".tr(),
                          subtitle: "order_page.Enjoy_your_meal".tr(),
                          isActive: status == 'completed',
                          isLast: true,
                          icon: Icons.home_rounded,
                        ),
                      ],

                      // خطوات التتبع للطلب الأحدث
                      const SizedBox(height: 30),
                      Text(
                        "order_page.Previous_Orders".tr(),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),

              SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  if (index == 0) return const SizedBox.shrink();

                  final data = allOrders[index].data() as Map<String, dynamic>;
                  final date = (data['createdAt'] as Timestamp?)?.toDate();
                  final String status = data['status'];
                  final formattedDate =
                      date != null
                          ? DateFormat(
                            'yyyy-MM-dd – HH:mm',
                            context.locale.toString(),
                          ).format(date)
                          : "order_page.No_date".tr();

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 5,
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColor.primaryColor.withOpacity(0.1),
                        child: Icon(
                          Icons.history,
                          color: AppColor.primaryColor,
                        ),
                      ),
                      title: Text(
                        "order_page.Order_Number".tr() +
                            " #${allOrders[index].id.substring(0, 5)}",
                      ),
                      subtitle: Text(formattedDate),
                      trailing: Text(
                        "order_page.$status".tr(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                }, childCount: allOrders.length),
              ),
            ],
          );
        },
      ),
    );
  }
}
