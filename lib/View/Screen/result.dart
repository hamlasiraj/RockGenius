import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tst/Core/Constant/allAssets.dart';

class ResultScreen extends StatelessWidget {
  final double result;
  final String rec;

  const ResultScreen({super.key, required this.result, required this.rec});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          Image.asset(height: 250, AppImageAsset.done),
          const SizedBox(height: 10),
          const Text(
            textAlign: TextAlign.center,
            "Your result is:",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          Text(
            textAlign: TextAlign.center,
            "$result",
            style: const TextStyle(
                fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            textAlign: TextAlign.start,
            "Description:",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            rec,
            style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}
