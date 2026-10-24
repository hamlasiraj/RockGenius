import 'package:flutter/material.dart';
import '../../Core/Constant/colors.dart';

class CustomizedButton extends StatelessWidget {
  final void Function()? onPressed;
  final String hint;
  const CustomizedButton(
      {super.key, required this.onPressed, required this.hint});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: double.maxFinite,
      child: MaterialButton(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 2),
        onPressed: onPressed,
        textColor: Colors.white,
        color: AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          hint,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
