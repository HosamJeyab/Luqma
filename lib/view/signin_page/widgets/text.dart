import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_text_style.dart';

class textPage extends StatelessWidget {
  const textPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('signin_page.welcome'.tr(), style: AppTextStyle.title),
        Text(
          'signin_page.Sign_in_to_enter_the_world_of_meals'.tr(),
          style: AppTextStyle.subTitle,
        ),
      ],
    );
  }
}
