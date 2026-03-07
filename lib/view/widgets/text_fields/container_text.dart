import 'package:flutter/material.dart';
import 'package:wastemonie_mobile_app_v2/view/widgets/text_fields/text_field.dart';

class ContainerTextField extends StatelessWidget {
  const ContainerTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.showDropdown = false,
    this.title,
    this.onTap,
    this.hintTextStyle,
  });

  final String? hintText;
  final bool showDropdown;
  final String? title;
  final TextEditingController controller;
  final VoidCallback? onTap;
  final TextStyle? hintTextStyle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppTextField(
        controller: controller,
        hintText: hintText,
        hintStyle: hintTextStyle,
        title: title,
        enabled: false,
        suffixIcon: showDropdown
            ? const Icon(Icons.arrow_drop_down, size: 30)
            : null,
      ),
    );
  }
}
