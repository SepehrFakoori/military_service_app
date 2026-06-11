import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';

class AppTextFormField extends StatelessWidget {
  final String labelText;
  final String? hintText;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  final String? initialValue;
  final bool? readOnly;
  final bool isOptional;
  final Widget? suffix;
  final GestureTapCallback? onTap;

  const AppTextFormField({
    super.key,
    required this.labelText,
    this.hintText,
    this.textInputAction,
    this.textInputType,
    this.initialValue,
    this.readOnly = false,
    this.suffix,
    this.onTap,
  }) : isOptional = false;

  const AppTextFormField.optional({
    super.key,
    required this.labelText,
    this.hintText,
    this.textInputAction,
    this.textInputType,
    this.initialValue,
    this.onTap,
  }) : readOnly = true,
       isOptional = true,
       suffix = null;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      maxLines: 1,
      keyboardType: textInputType,
      cursorColor: context.colors.secondary,
      textInputAction: textInputAction,
      initialValue: initialValue,
      readOnly: readOnly!,
      style: context.textTheme.titleMedium,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        suffixIcon: isOptional
            ? Icon(Icons.keyboard_arrow_down_rounded)
            : suffix,
      ),
    );
  }
}
