import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  /// REQUIRED
  final TextEditingController controller;

  /// OPTIONAL
  final FocusNode? focusNode;
  final String? hintText;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextInputType? keyboardType;
  final bool obscureText;
  final int maxLines;
  final bool readOnly;
  final EdgeInsetsGeometry? contentPadding;

  final Widget? prefix;
  final Widget? suffix;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final Color backgroundColor;
  final Color borderColor;
  final double borderRadius;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.controller,

    this.focusNode,
    this.hintText,
    this.textStyle,
    this.hintStyle,
    this.keyboardType,
    this.obscureText = false,
    this.maxLines = 1,
    this.readOnly = false,
    this.contentPadding,

    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,

    this.backgroundColor = Colors.white,
    this.borderColor = const Color(0xFFE0E0E0),
    this.borderRadius = 12,
    this.onTap,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).requestFocus(focusNode ?? FocusNode());
        onTap?.call();
      },
      child: Container(
        height: maxLines == 1 ? 50 : null,
        padding: contentPadding ?? const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (prefixIcon != null) ...[prefixIcon!, const SizedBox(width: 8)],

            if (prefix != null) ...[prefix!, const SizedBox(width: 6)],

            /// TEXT FIELD
            Expanded(
              child: TextField(
                cursorColor: Colors.black,
                cursorWidth: 1.2,
                controller: controller,
                focusNode: focusNode,
                keyboardType: keyboardType,
                obscureText: obscureText,
                maxLines: maxLines,
                readOnly: readOnly,
                textAlignVertical: TextAlignVertical.center,
                style:
                    textStyle ??
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle:
                      hintStyle ??
                      TextStyle(fontSize: 14, color: Colors.grey.shade500),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
                onChanged: onChanged,
              ),
            ),

            if (suffix != null) ...[const SizedBox(width: 6), suffix!],

            if (suffixIcon != null) ...[const SizedBox(width: 8), suffixIcon!],
          ],
        ),
      ),
    );
  }
}

class CustomFormTextField extends StatelessWidget {
  /// REQUIRED
  final TextEditingController controller;

  /// OPTIONAL
  final FocusNode? focusNode;
  final String? hintText;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextInputType? keyboardType;
  final bool obscureText;
  final int? maxLines;
  final bool readOnly;
  final EdgeInsetsGeometry? contentPadding;

  final Widget? prefix;
  final Widget? suffix;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final Color backgroundColor;
  final Color borderColor;
  final Color errorBorderColor;
  final double borderRadius;

  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final bool? alignLabelWithHint;

  const CustomFormTextField({
    super.key,
    required this.controller,
    this.focusNode,
    this.hintText,
    this.textStyle,
    this.hintStyle,
    this.keyboardType,
    this.obscureText = false,
    this.maxLines = 1,
    this.readOnly = false,
    this.contentPadding,
    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,
    this.backgroundColor = Colors.white,
    this.borderColor = const Color(0xFFE0E0E0),
    this.errorBorderColor = Colors.red,
    this.borderRadius = 12,
    this.onTap,
    this.onChanged,
    this.validator,
    this.inputFormatters,
    this.alignLabelWithHint = false,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: validator,
      initialValue: controller.text,
      builder: (field) {
        final hasError = field.hasError;
        final bool isSingleLine = maxLines == 1;
        final bool isMultiline = maxLines == null || maxLines! > 1;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                FocusScope.of(context).requestFocus(focusNode ?? FocusNode());
                onTap?.call();
              },
              child: Container(
                height: isSingleLine ? 50 : 50, // ✅ auto expand
                padding:
                    contentPadding ??
                    (isSingleLine
                        ? const EdgeInsets.symmetric(horizontal: 12)
                        : const EdgeInsets.symmetric(horizontal: 12)),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(borderRadius),
                  border: Border.all(
                    color: hasError ? errorBorderColor : borderColor,
                    width: hasError ? 1.5 : 1,
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    /// PREFIX ICON
                    if (prefixIcon != null)
                      IconTheme(
                        data: IconThemeData(color: Colors.grey.shade500),
                        child: Row(
                          children: [prefixIcon!, const SizedBox(width: 8)],
                        ),
                      ),

                    if (prefix != null) ...[prefix!, const SizedBox(width: 6)],

                    /// TEXT FIELD
                    Expanded(
                      child: TextFormField(
                        cursorWidth: 1.2,

                        controller: controller,
                        focusNode: focusNode,
                        keyboardType: keyboardType,
                        obscureText: obscureText,
                        maxLines: maxLines,
                        readOnly: readOnly,
                        cursorColor: Colors.black,
                        textAlignVertical: TextAlignVertical.center,
                        style:
                            textStyle ??
                            const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                        validator: (_) => null,
                        decoration: InputDecoration(
                          hintText: hintText,
                          hintStyle:
                              hintStyle ??
                              TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade500,
                              ),
                          border: InputBorder.none,

                          /// hide default error UI
                          errorStyle: const TextStyle(height: 0, fontSize: 0),

                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        onChanged: (value) {
                          field.didChange(value);
                          onChanged?.call(value);
                        },
                        inputFormatters: inputFormatters,
                      ),
                    ),

                    if (suffix != null) ...[const SizedBox(width: 6), suffix!],

                    /// SUFFIX ICON
                    if (suffixIcon != null)
                      IconTheme(
                        data: IconThemeData(color: Colors.grey.shade500),
                        child: Row(
                          children: [const SizedBox(width: 8), suffixIcon!],
                        ),
                      ),
                  ],
                ),
              ),
            ),

            /// ✅ ERROR TEXT BELOW FIELD
            if (hasError)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  field.errorText ?? '',
                  style: TextStyle(fontSize: 12, color: errorBorderColor),
                ),
              ),
          ],
        );
      },
    );
  }
}
