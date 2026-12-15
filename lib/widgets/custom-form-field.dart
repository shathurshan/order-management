import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  TextInputType? textInputType;
  TextInputAction? textInputAction;
  String? hintText;
  IconData? prefixIcon;
  double? outlineBorderRadius;
  TextEditingController? controller;
  Function(String?)? validator;
  CustomTextField({
    super.key,
    this.textInputType,
    this.textInputAction,
    this.hintText,
    this.prefixIcon,
    this.outlineBorderRadius,
    this.validator,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: textInputType,
      textInputAction: textInputAction,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(prefixIcon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(outlineBorderRadius ?? 12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(outlineBorderRadius ?? 12),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(outlineBorderRadius ?? 12),
          borderSide: const BorderSide(
            color: Colors.grey,
            width: 1.5,
          ),
        ),
      ),
      validator: (value) => validator != null ? validator!(value) : null,
    );
  }
}
