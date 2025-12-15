import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CostomFromField extends StatelessWidget {
  String? hintText;
  String? labelText;
  TextEditingController? controller;
  TextInputType? keyboardType;
  String? Function(String?)? validator;
  Widget?prefixIcon ;
  CostomFromField({
    super.key,
    this.hintText,
    this.labelText,
    this.controller,
    this.keyboardType,
    this.validator,
    this.prefixIcon
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType ?? TextInputType.text,
      controller: controller,
      decoration: InputDecoration(
        filled:true,
        fillColor:Color(0xff201A43),
        hintText: hintText ?? "",
        prefixIcon:prefixIcon,
        hintStyle: TextStyle(fontSize:16.sp, color: Colors.white70),
        labelText: labelText,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(61.r),
          borderSide: BorderSide(color: Color(0xff201A43)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(61.r),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(61.r),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(61.r),
          borderSide: BorderSide(color: Color(0xff201A43)),
        ),
      ),
      validator: validator,
    );
  }
}