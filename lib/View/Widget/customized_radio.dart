import 'package:flutter/material.dart';
import '../../Core/Constant/colors.dart';

class CustomizedRadio extends StatelessWidget {
  final String data;
  final dynamic value;
  final void Function(dynamic)? onChanged;
  final dynamic groupValue;
  const CustomizedRadio(
      {super.key,
      required this.data,
      this.onChanged,
      this.value,
      this.groupValue});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(children: [
        Radio(
          visualDensity:
              const VisualDensity(horizontal: VisualDensity.minimumDensity),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          activeColor: AppColor.primaryColor,
          value: value,
          onChanged: onChanged,
          groupValue: groupValue,
        ),
        const SizedBox(width: 3),
        InkWell(child: Text(data)),
      ]),
    );
  }
}
