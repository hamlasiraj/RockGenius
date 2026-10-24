import 'package:flutter/material.dart';

import '../../Core/Constant/colors.dart';

class SwitchScreen extends StatelessWidget {
  final void Function() onTap1;
  final void Function() onTap2;
  final Widget? child1;
  final Widget? child2;
  const SwitchScreen(
      {super.key,
      required this.onTap1,
      required this.onTap2,
      this.child1,
      this.child2});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: const [BoxShadow(color: AppColor.shadow, blurRadius: 5)]),
      child: Row(children: [
        Expanded(child: InkWell(onTap: onTap1, child: child1)),
        Expanded(child: InkWell(onTap: onTap2, child: child2)),
      ]),
    );
  }
}
