import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_const.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/core/utils/handle_back.dart';
import 'package:luqma/core/utils/snackbar_helper.dart';
import 'package:luqma/core/widgets/button.dart';
import 'package:luqma/core/widgets/form_field.dart';
import 'package:luqma/core/widgets/logo.dart';
import 'package:luqma/core/widgets/text_button.dart';
import 'package:luqma/provider/auth_provider.dart';
import 'package:luqma/view/signup_page/widgets/test.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  Signup({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return WillPopScope(
      onWillPop: () => HandleBack.handelBack(context),
      child: Scaffold(
        backgroundColor: AppColor.background,
        appBar: AppBar(
          actions: [
            //language
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: DropdownButton<String>(
                  icon: Icon(Icons.language),
                  underline: Container(),
                  iconDisabledColor: AppColor.primaryColor,
                  iconEnabledColor: AppColor.primaryColor,
                  value: context.locale.languageCode,
                  items: const [
                    DropdownMenuItem(value: 'en', child: Text(' English ')),
                    DropdownMenuItem(value: 'ar', child: Text('  العربية')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      context.setLocale(Locale(value));
                    }
                  },
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppConst.padding),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    logo(),
                    const SizedBox(height: 20),
                    textPage(),
                    const SizedBox(height: 30),

                    formField(
                      password: false,
                      text: 'signup_page.user_name'.tr(),
                      hintText: 'signup_page.your_name'.tr(),
                      controller: authProvider.usernamecontroller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'signup_page.Please_enter_your_username'.tr();
                        }
                        return null;
                      },
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 15),
                    formField(
                      password: false,
                      text: 'signup_page.email'.tr(),
                      hintText: 'name@example.com'.tr(),
                      controller: authProvider.emailcontroller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'signup_page.Please_enter_your_email'.tr();
                        } else if (!value.contains('@') ||
                            !value.contains('.') ||
                            value.length < 5) {
                          return 'signup_page.Please_enter_a_valid_email'.tr();
                        }
                        return null;
                      },
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 15),
                    formField(
                      password: true,
                      text: 'signup_page.password'.tr(),
                      hintText: 'signup_page.Enter_your_password'.tr(),
                      controller: authProvider.passwordcontroller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'signup_page.Please_enter_your_password'.tr();
                        } else if (value.length < 6) {
                          return 'signup_page.Password_must_be_at_least_6_characters'
                              .tr();
                        }
                        return null;
                      },
                      keyboardType: TextInputType.visiblePassword,
                    ),
                    const SizedBox(height: 15),
                    formField(
                      keyboardType: TextInputType.visiblePassword,
                      password: true,
                      text: 'signup_page.Confirm_Password'.tr(),
                      hintText: 'signup_page.Re_enter_your_password'.tr(),
                      controller: authProvider.confirmPasswordcontroller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'signup_page.Please_enter_your_password'.tr();
                        } else if (value.length < 6) {
                          return 'signup_page.Password_must_be_at_least_6_characters'
                              .tr();
                        } else if (value !=
                            authProvider.passwordcontroller.text) {
                          return 'signup_page.Passwords_do_not_match'.tr();
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 15),
                    formField(
                      password: false,
                      text: 'signup_page.phone_number'.tr(),
                      hintText: 'signup_page.your_phone_number'.tr(),
                      controller: authProvider.phonecontroller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'signup_page.Please_enter_your_phone_number'
                              .tr();
                        } else if (value.length < 10) {
                          return 'signup_page.Phone_number_must_be_at_least_10_digits'
                              .tr();
                        } else if (!value.contains(RegExp(r'^[0-9]+$'))) {
                          return 'signup_page.Phone_number_must_contain_only_digits'
                              .tr();
                        }
                        return null;
                      },
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 30),

                    Button<AuthProvider>(
                      loadingSelector: (provider) => provider.isLoading,
                      onTap:
                          authProvider.isLoading
                              ? null
                              : () async {
                                if (_formKey.currentState!.validate()) {
                                  if (authProvider
                                          .emailcontroller
                                          .text
                                          .isNotEmpty &&
                                      authProvider
                                          .passwordcontroller
                                          .text
                                          .isNotEmpty &&
                                      authProvider
                                          .confirmPasswordcontroller
                                          .text
                                          .isNotEmpty &&
                                      authProvider
                                          .usernamecontroller
                                          .text
                                          .isNotEmpty &&
                                      authProvider
                                          .phonecontroller
                                          .text
                                          .isNotEmpty) {
                                    bool success = await authProvider
                                        .registerUser(
                                          authProvider.usernamecontroller.text,
                                          authProvider.emailcontroller.text,
                                          authProvider.passwordcontroller.text,
                                          authProvider.phonecontroller.text,
                                        );
                                    if (success) {
                                      AppSnackBar.showSuccess(
                                        context,
                                        "signup_page.Success_Account_Created"
                                            .tr(),
                                      );
                                      Navigator.pushReplacementNamed(
                                        context,
                                        '/signin',
                                      );
                                    } else {
                                      AppSnackBar.showError(
                                        context,
                                        "signup_page.Failed_to_create_account"
                                            .tr(),
                                      );
                                    }
                                  }
                                }
                              },
                      text:
                          authProvider.isLoading
                              ? "signup_page.Loading".tr()
                              : "signup_page.Register".tr(),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "signup_page.Already_have_an_account".tr(),
                          style: AppTextStyle.subTextButton,
                        ),
                        textButton(
                          onTap: () {
                            Navigator.popAndPushNamed(context, '/signin');
                          },
                          text: "signup_page.Sign_In".tr(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
