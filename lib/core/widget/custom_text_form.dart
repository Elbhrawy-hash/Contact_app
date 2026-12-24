import 'package:contact_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextForm extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputAction textInputAction;
   final TextInputType keyboardType;
   final String hintText;
  const CustomTextForm({super.key, required this.controller, this.validator, required this.textInputAction, required this.keyboardType, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:controller ,
      validator: validator,
      textInputAction:textInputAction ,
      autocorrect: true,
      cursorRadius: Radius.circular(16),
      cursorColor: AppColors.gold,
      keyboardType: keyboardType,
      style: TextStyle(fontSize: 16,color: AppColors.gold,fontWeight: .w500),

      decoration: InputDecoration(
        fillColor: AppColors.gold,
        hintText:hintText ,
        hintStyle: TextStyle(fontWeight: .w500,fontSize: 20,color: AppColors.lightGray),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: AppColors.gold,
                width: 2
          )

        ),
            focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
            color: AppColors.gold,
            width: 2
        ),
    ),
          enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
            color: AppColors.gold,
            width: 2
        ),
    ),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
                color: Colors.red,
                width: 2
            )

        ),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                  color: Colors.red,
                  width: 2
              )

          )
      ),

    );
  }
}
