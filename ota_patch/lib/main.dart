import 'package:flutter/material.dart';
import 'package:eval_annotation/eval_annotation.dart';

@RuntimeOverride('#home_page')
Widget updatedHomePage(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text(
        'This My Flutter App v2',
        style: TextStyle(color: Colors.white),
      ),
      centerTitle: true,

      backgroundColor: Colors.red,
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'This is OTA Patch App V2',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              print('OTA Patch button clicked!');
            },
            child: const Text('Test Dynamic Logic'),
          ),
        ],
      ),
    ),
  );
}
