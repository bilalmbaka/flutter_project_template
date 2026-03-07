import 'package:flutter/material.dart';
import 'package:wastemonie_mobile_app_v2/core/style/app_colors.dart';

class ItemRow extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final String? details;
  final Widget? trailingWidget;

  const ItemRow({
    super.key,
    required this.onTap,
    required this.title,
    this.trailingWidget,
    this.details,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: AppColors.transparent,
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontSize: 16),
            ),
            if (trailingWidget != null) trailingWidget!,
            if (details != null)
              Text(
                details!,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }
}
