import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_text_style.dart';

class TermsPrivacy extends StatelessWidget {
  const TermsPrivacy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,

          children: [
            Text("setting_page.Terms_Privacy".tr(), style: AppTextStyle.appbar),
            Text(
              DateFormat(
                'EEEE,  MMM d',
                context.locale.toString(),
              ).format(DateTime.now()),
              style: AppTextStyle.subAppbar,
            ),
          ],
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
          color: AppColor.primaryColor,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(
              Icons.privacy_tip_outlined,
              color: AppColor.primaryColor,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "setting_page.Terms_of_Use".tr(),
                  style: AppTextStyle.appbar,
                ),
                Text(
                  //                   '''By using Luqma, you agree to provide accurate information for your orders and reservations.

                  // The application is designed to browse the menu, place orders, and manage your personal profile within the store.

                  // Users must not use the application for any fraudulent activities or to interfere with the store's operations.

                  // We reserve the right to update our services, menu prices, or application features to improve your experience.''',
                  "setting_page.Terms_of_Use_Content".tr(),
                  style: AppTextStyle.subAppbar.copyWith(
                    color: AppColor.primaryTextColor,
                  ),
                ),
                Divider(),
                Text("setting_page.Privacy".tr(), style: AppTextStyle.appbar),
                Text(
                  //                   '''We value your privacy. Luqma collects and stores data necessary to provide our services, including:

                  // * Personal profile information (Name, Phone, Email)

                  // * Order history and preferences

                  // * Location data (if shared) to facilitate delivery or pickup

                  //  Your data is used to process orders, provide customer support, and send relevant updates. We do not sell your personal information to third parties.''',
                  "setting_page.Privacy_Content".tr(),
                  style: AppTextStyle.subAppbar.copyWith(
                    color: AppColor.primaryTextColor,
                  ),
                ),
                Divider(),
                Text(
                  "setting_page.Responsibility".tr(),
                  style: AppTextStyle.appbar,
                ),
                Text(
                  //                   '''You are responsible for maintaining the confidentiality of your account credentials. Any activity performed under your account is your responsibility. Please notify us immediately if you suspect unauthorized access.''',
                  "setting_page.Responsibility_Content".tr(),
                  style: AppTextStyle.subAppbar.copyWith(
                    color: AppColor.primaryTextColor,
                  ),
                ),
                Divider(),
                Text("setting_page.Support".tr(), style: AppTextStyle.appbar),
                Text(
                  //                   '''Your satisfaction is our priority. If you have questions regarding these terms or encounter any technical issues, please reach out via the 'Contact Us' section in your profile.'''
                  "setting_page.Support_Content".tr(),
                  style: AppTextStyle.subAppbar.copyWith(
                    color: AppColor.primaryTextColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
