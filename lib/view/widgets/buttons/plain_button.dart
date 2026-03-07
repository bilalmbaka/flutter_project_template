import 'package:flutter/material.dart';

import '../../../core/helpers/helpers.dart';
import '../../../core/style/app_colors.dart';

class PlainButton extends StatelessWidget {
  final Widget? child;
  final String? buttonText;
  final bool isLoading;
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? textColor;

  const PlainButton({
    super.key,
    this.child,
    this.buttonText,
    this.onTap,
    this.isLoading = false,
    this.height,
    this.width,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? () {} : onTap,
      style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
        elevation: WidgetStateProperty.all(0),
        fixedSize: WidgetStatePropertyAll(
          Size(width ?? AppHelpers.getScreenWidth(context), height ?? 47),
        ),
        backgroundColor: backgroundColor != null
            ? WidgetStateProperty.all(backgroundColor)
            : null,
      ),
      child:
          child ??
          (isLoading
              ? CircularProgressIndicator.adaptive()
              : Text(
                  buttonText ?? "",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: textColor ?? AppColors.white,
                  ),
                )),
    );
  }
}
