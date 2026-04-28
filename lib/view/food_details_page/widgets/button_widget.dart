import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_const.dart';
import 'package:luqma/core/const/app_color.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget({super.key, required this.text, required this.onPressed});
  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(200, 50),
        backgroundColor: AppColor.primaryColor,
        foregroundColor: AppColor.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: EdgeInsets.symmetric(
          horizontal: AppConst.padding,
          vertical: AppConst.padding,
        ),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
