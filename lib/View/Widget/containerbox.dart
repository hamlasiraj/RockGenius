import 'package:flutter/material.dart';

import '../../Core/Constant/colors.dart';

class ContainerBox extends StatelessWidget {
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  const ContainerBox({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      alignment: Alignment.center,
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(color: AppColor.shadow, blurRadius: 5, spreadRadius: 0.5)
          ]),
      child: child,
    );
  }
}
