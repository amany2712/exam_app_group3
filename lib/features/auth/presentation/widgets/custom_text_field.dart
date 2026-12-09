import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextInputAction textInputAction; // NEW
  final String? Function(String?)? validator; // NEW

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.validator,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isObscure = true;

  OutlineInputBorder _border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      obscureText: widget.isPassword && isObscure,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        errorStyle: const TextStyle(fontSize: 11),
        // Keep the message from stretching a field inside a Row
        errorMaxLines: 2,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  isObscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                onPressed: () => setState(() => isObscure = !isObscure),
              )
            : null,
        border: _border(AppColors.txGreyColor),
        enabledBorder: _border(AppColors.txGreyColor),
        focusedBorder: _border(AppColors.primaryColor, 1.5),
        errorBorder: _border(Colors.red),          // NEW
        focusedErrorBorder: _border(Colors.red, 1.5), // NEW
      ),
    );
  }
}
