import 'package:contact/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

typedef Validator = String? Function(String? value);

class CustomTextFormField extends StatelessWidget {
  CustomTextFormField({
    super.key,
    required this.keyBoardType,
    required this.textEditingController,
    required this.hintText,
    required this.validator,
  });

  TextEditingController textEditingController;
  String hintText;
  TextInputType keyBoardType;
  Validator validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: textEditingController,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          keyboardType: keyBoardType,
          style: TextStyle(fontSize: 16, fontWeight: .w400, color: AppColors.gold),

          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              fontSize: 16,
              fontWeight: .w400,
              color: AppColors.gold,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.gold),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.gold),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.gold),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.red),
            ),
          ),
        ),
        SizedBox(height: 8),
      ],
    );
  }
}
