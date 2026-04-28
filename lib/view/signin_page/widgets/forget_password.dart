import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_const.dart';
import 'package:luqma/core/utils/snackbar_helper.dart';
import 'package:luqma/core/widgets/appbar.dart';
import 'package:luqma/core/widgets/button.dart';
import 'package:luqma/core/widgets/form_field.dart';
import 'package:luqma/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});
  final TextEditingController emailController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(title: "signin_page.forget_password".tr(), icon: Icons.lock_outline),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppConst.padding),
          child: Column(
            spacing: AppConst.spacing,
            children: [
              //text field for email
              formField(
                controller: emailController,
                hintText: "signin_page.Please_enter_your_email".tr(),
                text: "name@example.com",
                validator: (value) {
                  if (value!.isEmpty) {
                    return "signin_page.Please_enter_your_email".tr();
                  }
                  return null;
                },
                password: false,
                keyboardType: TextInputType.emailAddress,
              ),
              //send reset email button
              Button<AuthProvider>(
                text: "signin_page.send_reset_email".tr(),
                onTap: () async {
                  final email = emailController.text.trim();

                  if (email.isEmpty) {
                    AppSnackBar.showError(context, "signin_page.Please_enter_your_email".tr());
                    return;
                  }

                  try {
                    await context.read<AuthProvider>().forgetPassword(email);

                    if (context.mounted) {
                      AppSnackBar.showSuccess(
                        context,
                        "signin_page.Password_reset_email_sent".tr(),
                      );
                      Navigator.pop(context);
                    }
                  } catch (e) {
                    if (context.mounted) {
                      AppSnackBar.showError(context, "signin_page.error".tr());
                    }
                  }
                },
                loadingSelector: (provider) => provider.isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
