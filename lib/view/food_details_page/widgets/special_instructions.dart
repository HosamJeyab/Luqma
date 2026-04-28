import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SpecialInstructions extends StatelessWidget {
  const SpecialInstructions({super.key, required this.controller});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: 3,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        hintText: "food_details.Enter_your_instructions".tr(),
      ),
    );
  }
}
