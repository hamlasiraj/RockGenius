import 'package:flutter/material.dart';
import 'package:tst/Core/Constant/colors.dart';

class CustomizedDropDownButton extends StatelessWidget {
  final String hint;
  final List<DropdownMenuItem<dynamic>>? items;
  final void Function(dynamic)? onChanged;
  const CustomizedDropDownButton(
      {super.key, required this.hint, this.items, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: DropdownButtonFormField(
          isExpanded: true,
          decoration: const InputDecoration(
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColor.primaryColor))),
          hint: Text(hint),
          items: items,
          onChanged: onChanged),
    );
  }
}
