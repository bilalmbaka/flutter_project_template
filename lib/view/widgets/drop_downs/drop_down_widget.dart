import 'package:flutter/material.dart';
import 'package:wastemonie_mobile_app_v2/core/style/app_colors.dart';

class DropDownWidgetType<T> {
  final String title;
  final T value;

  const DropDownWidgetType({required this.title, required this.value});
}

class DropDownWidget<T> extends StatelessWidget {
  final List<DropDownWidgetType<T>> items;
  final DropDownWidgetType<T>? selectedItem;
  final Function(T?) onChanged;
  final String? title;
  final double? width;

  const DropDownWidget({
    super.key,
    required this.items,
    this.selectedItem,
    required this.onChanged,
    this.title,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Row(),
          if (title != null)
            Text(
              title!,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontSize: 14),
            ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 17),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                color:
                    Theme.of(
                      context,
                    ).inputDecorationTheme.border?.borderSide.color ??
                    AppColors.grey12,
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<T>(
                value: selectedItem?.value,
                items: items
                    .map(
                      (e) => DropdownMenuItem(
                        value: e.value,
                        child: Text(
                          e.title,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(fontSize: 14),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
