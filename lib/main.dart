import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

import 'root.dart';

void main() {
  runApp(DevicePreview(
    enabled:true,
    builder: (context) => FoodGo(), // Wrap your app
  ),);
}

class FoodGo extends StatelessWidget {
  const FoodGo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FoodGo',

      home: Root(),
    );
  }
}

