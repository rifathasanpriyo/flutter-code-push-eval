import 'package:flutter/material.dart';
import 'package:flutter_eval/flutter_eval.dart';
import 'package:flutter_eval/widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return HotSwapLoader(
      key: const Key('hot_swap_loader'),

      //your server url
      uri: 'http://192.***.88:8000/patch_v1.evc',
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return HotSwap(
      id: '#home_page',
      args: [$BuildContext.wrap(context)],
      childBuilder: (context) => Scaffold(
        appBar: AppBar(
          title: const Text('Original App (v1.0)'),
          backgroundColor: Colors.blue,
        ),
        body: const Center(
          child: Text(
            'Normal app design v1',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
