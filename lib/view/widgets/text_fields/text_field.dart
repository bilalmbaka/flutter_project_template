import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.hideText = false,
    this.toggleVisibilityFromOutside,
    required this.controller,
    this.onChanged,
    this.focusNode,
    this.fillColor,
    this.borderColor,
    this.hintStyle,
    this.filled = false,
    this.showVisibilityIcon = true,
    this.keyboardType,
    this.textAlign = TextAlign.left,
    this.width,
    this.height,
    this.prefixWidth,
    this.prefixHeight,
    this.suffixWidth,
    this.suffixHeight,
    this.maxLines,
    this.formFieldValidator,
    this.hintText,
    this.expands = false,
    this.suffixIcon,
    this.enabled = true,
    this.textStyle,
    this.contentPadding,
    this.border,
    this.autoValidate = false,
    this.prefixIcon,
    this.title,
    this.maxLength,
    this.textInputFormatters,
  });

  final bool hideText;
  final int? maxLength;
  final double? width;
  final double? height;
  final TextAlign textAlign;
  final Color? borderColor;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextEditingController controller;
  final FormFieldValidator<String>? formFieldValidator;
  final Function(String)? onChanged;
  final String? hintText;
  final Color? fillColor;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final bool expands;
  final EdgeInsets? contentPadding;
  final bool filled;
  final bool showVisibilityIcon;
  final bool? toggleVisibilityFromOutside;
  final double? prefixWidth;
  final double? prefixHeight;
  final double? suffixWidth;
  final double? suffixHeight;
  final int? maxLines;
  final InputBorder? border;
  final bool autoValidate;
  final bool enabled;
  final String? title;
  final List<TextInputFormatter>? textInputFormatters;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool obscureText = false;

  void toggleVisibility() {
    setState(() {
      obscureText = !obscureText;
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        obscureText = widget.hideText;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          if (widget.title != null)
            Text(
              widget.title!,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontSize: 14),
            ),

          TextFormField(
            controller: widget.controller,
            textAlign: widget.textAlign,
            onChanged: widget.onChanged,
            focusNode: widget.focusNode,
            validator: widget.formFieldValidator,
            expands: widget.expands,
            textAlignVertical: TextAlignVertical.center,
            inputFormatters: widget.textInputFormatters,
            cursorHeight: 20,
            minLines: null,
            enabled: widget.enabled,
            autovalidateMode: (widget.autoValidate)
                ? AutovalidateMode.onUserInteraction
                : null,
            maxLines: (widget.expands) ? null : 1,
            maxLength: widget.maxLength,
            keyboardType: widget.keyboardType,
            obscuringCharacter: "*",
            style: widget.textStyle ?? Theme.of(context).textTheme.bodyMedium,
            obscureText: widget.toggleVisibilityFromOutside ?? obscureText,
            decoration: InputDecoration(
              contentPadding:
                  widget.contentPadding ??
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
              hintText: widget.hintText,
              hintStyle: widget.hintStyle,
              filled: widget.filled,
              fillColor: widget.fillColor,
              isDense: false,
              counter: null,
              counterText: "",
              errorStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.redAccent,
                height: 0,
              ),
              border: widget.border,
              disabledBorder: widget.border,
              enabledBorder: widget.border,
              focusedBorder: widget.border,
              suffixIconConstraints:
                  (widget.suffixWidth != null && widget.suffixHeight != null)
                  ? BoxConstraints(
                      maxHeight: widget.suffixHeight!,
                      maxWidth: widget.suffixWidth!,
                    )
                  : null,

              prefixIconConstraints:
                  (widget.prefixWidth != null && widget.prefixHeight != null)
                  ? BoxConstraints(
                      maxHeight: widget.prefixHeight!,
                      maxWidth: widget.prefixWidth!,
                    )
                  : null,
              prefixIcon: widget.prefixIcon,
              suffixIcon:
                  widget.suffixIcon ??
                  ((widget.hideText && widget.showVisibilityIcon)
                      ? IconButton(
                          onPressed: () => toggleVisibility(),
                          icon: (obscureText)
                              ? const Icon(Icons.visibility_off_outlined)
                              : const Icon(Icons.visibility_outlined),
                        )
                      : null),
            ),
          ),
        ],
      ),
    );
  }
}
