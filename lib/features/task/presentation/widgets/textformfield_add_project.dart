import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class TextformfieldAddProject extends StatelessWidget {
  final String title;
  final String? Function(String?)? validator;
  final int maxlines;
  final TextEditingController controller;

  const TextformfieldAddProject({super.key,required this.title, required this.maxlines, required this.controller, this.validator});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller:  controller,
      maxLines: maxlines,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.secondaryColor),
        ),
        label:  Text(
          title,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
