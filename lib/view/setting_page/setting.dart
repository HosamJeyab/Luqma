import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/core/utils/snackbar_helper.dart';
import 'package:luqma/core/widgets/appbar.dart';
import 'package:luqma/provider/auth_provider.dart';
import 'package:luqma/provider/bottom_nav_bar_provider.dart';
import 'package:luqma/provider/credit_card_provider.dart';
import 'package:luqma/view/setting_page/widgets/SettingsItemTile.dart';
import 'package:luqma/view/setting_page/widgets/contact_utils.dart';
import 'package:provider/provider.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          title: "setting_page.Setting".tr(),
          icon: Icons.settings,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            //contact support
            SettingsItemTile(
              title: "setting_page.Contact_Support".tr(),
              icon: Icons.person,
              onTap: () {
                ContactUtils.showContactOptions(context);
              },
            ),
            //terms and privacy
            SettingsItemTile(
              title: "setting_page.Terms_Privacy".tr(),
              icon: Icons.privacy_tip_outlined,
              onTap: () {
                Navigator.pushNamed(context, '/terms_privacy');
              },
            ),
            //language
            SettingsItemTile(
              title: "setting_page.language".tr(),
              icon: Icons.language,
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder:
                      (context) => Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            title: const Text("العربية"),
                            onTap: () {
                              context.setLocale(const Locale('ar'));
                              Navigator.pop(context);
                            },
                          ),
                          ListTile(
                            title: const Text("English"),
                            onTap: () {
                              context.setLocale(const Locale('en'));
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                );
              },
            ),
            //auto sign out
            SettingsItemTile(
              title: "setting_page.Auto_log_Out".tr(),
              icon: Icons.security,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Consumer<AuthProvider>(
                      builder: (context, authProvider, child) {
                        return AlertDialog(
                          title: Text("setting_page.Auto_log_Out".tr()),
                          content: Text(
                            "setting_page.Are_you_sure_you_want_enable_auto_log_out"
                                .tr(),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                "setting_page.Done".tr(),
                                style: AppTextStyle.subTitle.copyWith(
                                  color: AppColor.primaryColor,
                                ),
                              ),
                            ),
                            Switch(
                              value: authProvider.isAutoSignOut,
                              activeColor: AppColor.primaryColor,

                              onChanged: (value) {
                                authProvider.toggleAutoSignOut();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
            ),
            //change password
            SettingsItemTile(
              title: "setting_page.Change_Password".tr(),
              icon: Icons.lock_outline,
              onTap: () {
                Navigator.pushNamed(context, '/change_password');
              },
            ),

            //delete credit card
            SettingsItemTile(
              title: "setting_page.Delete_credit_Card".tr(),
              icon: Icons.credit_card,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Consumer<AuthProvider>(
                      builder: (context, authProvider, child) {
                        return AlertDialog(
                          title: Text("setting_page.Delete_credit_Card".tr()),
                          content: Text(
                            "setting_page.Are_you_sure_you_want_delete_credit_card"
                                .tr(),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                "setting_page.No".tr(),
                                style: AppTextStyle.subTitle,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                if (context
                                    .read<CreditCardProvider>()
                                    .isCardAdded) {
                                  AppSnackBar.showSuccess(
                                    context,
                                    "setting_page.Card_Deleted_Successfully"
                                        .tr(),
                                  );
                                  context
                                      .read<CreditCardProvider>()
                                      .deleteCard();
                                  Navigator.pop(context);
                                } else {
                                  AppSnackBar.showError(
                                    context,
                                    "setting_page.No_Card_Found".tr(),
                                  );
                                }
                              },
                              child: Text(
                                "setting_page.Yes".tr(),
                                style: AppTextStyle.subTitle,
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
            ),
            //log out
            SettingsItemTile(
              title: "setting_page.log_out".tr(),
              icon: Icons.logout,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text(
                        "setting_page.log_out".tr(),
                        style: AppTextStyle.appbar,
                      ),
                      content: Text(
                        "setting_page.Are_you_sure_you_want_log_out".tr(),
                        style: AppTextStyle.subTitle,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            "setting_page.Cancel".tr(),
                            style: AppTextStyle.subTitle,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            context.read<AuthProvider>().signOut();
                            if (context.mounted) {
                              context.read<BottomNavBarProvider>().reset();

                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                '/signin',
                                (route) => false,
                              );
                            }
                          },
                          child: Text(
                            "setting_page.log_out".tr(),
                            style: AppTextStyle.subTitle,
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            Spacer(),
            //version
            Text(
              "setting_page.Version".tr() + " 1.0.0",
              style: AppTextStyle.subTitle,
            ),
          ],
        ),
      ),
    );
  }
}
