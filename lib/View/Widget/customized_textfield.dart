import 'package:flutter/material.dart';
import 'package:tst/Core/Constant/colors.dart';

class CustomizedTextField extends StatelessWidget {
  final String? labelText;
  final String? lowerLabel;
  final TextEditingController? controller;
  const CustomizedTextField(
      {super.key, this.labelText, this.lowerLabel, this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
              controller: controller,
              cursorColor: AppColor.primaryColor,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: labelText,
                floatingLabelStyle: const TextStyle(color: AppColor.black),
                border: const OutlineInputBorder(),
                focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: AppColor.primaryColor)),
              )),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: lowerLabel == null
                ? null
                : Text(
                    lowerLabel!,
                    style: const TextStyle(color: AppColor.shadow),
                  ),
          )
        ],
      ),
    );
  }
}
