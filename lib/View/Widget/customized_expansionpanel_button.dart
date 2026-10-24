import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Core/Constant/colors.dart';

class CustomizedExpansionPanelButton extends StatelessWidget {
  final void Function()? onTap;
  final String? hintText;

  const CustomizedExpansionPanelButton({super.key, this.onTap, this.hintText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
          readOnly: true,
          decoration: InputDecoration(
              border: const OutlineInputBorder(),
              focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: AppColor.primaryColor)),
              hintText: hintText),
          onTap: onTap),
    );
  }
}
