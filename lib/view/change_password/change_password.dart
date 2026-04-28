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

class ChangePassword extends StatelessWidget {
  ChangePassword({super.key});

  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(title: "setting_page.Change_Password".tr(), icon: Icons.lock_outline),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppConst.padding),
          child: Form(
            key: _formKey,
            child: Column(
              spacing: AppConst.spacing,
              children: [
                formField(
                  keyboardType: TextInputType.visiblePassword,
                  controller: oldPasswordController,
                  hintText: "setting_page.Enter_your_old_password".tr(),
                  text: "setting_page.Old_Password".tr(),
                  validator: (value) => value!.isEmpty ? "setting_page.Required".tr() : null,
                  password: true,
                ),

                formField(
                  keyboardType: TextInputType.visiblePassword,
                  controller: newPasswordController,
                  hintText: "setting_page.Enter_your_new_password".tr(),
                  text: "setting_page.New_Password".tr(),
                  validator:
                      (value) => value!.length < 6 ? "setting_page.Min_6_characters".tr() : null,
                  password: true,
                ),

                formField(
                  keyboardType: TextInputType.visiblePassword,
                  controller: confirmPasswordController,
                  hintText: "setting_page.Confirm_your_new_password".tr(),
                  text: "setting_page.Confirm_Password".tr(),
                  validator: (value) => value!.isEmpty ? "setting_page.Required".tr() : null,
                  password: true,
                ),

                const SizedBox(height: 10),

                Button<AuthProvider>(
                  text: "setting_page.Change_Password".tr(),
                  loadingSelector: (provider) => provider.isLoading,
                  onTap: () async {
                    if (!_formKey.currentState!.validate()) return;

                    final oldPass = oldPasswordController.text.trim();
                    final newPass = newPasswordController.text.trim();
                    final confirmPass = confirmPasswordController.text.trim();

                    if (newPass != confirmPass) {
                      AppSnackBar.showError(context, "setting_page.Passwords_do_not_match".tr());
                      return;
                    }

                    final success = await context
                        .read<AuthProvider>()
                        .changePassword(oldPass, newPass);

                    if (context.mounted) {
                      if (success) {
                        AppSnackBar.showSuccess(
                          context,
                          "setting_page.Password_updated_successfully".tr(),
                        );
                        Navigator.pop(context);
                      } else {
                        AppSnackBar.showError(
                          context,
                          "setting_page.Current_password_is_incorrect".tr(),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
