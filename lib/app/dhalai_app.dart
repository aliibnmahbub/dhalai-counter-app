import 'package:flutter/material.dart';
import 'package:dhalai_counter/core/constants/app_strings.dart';
import 'package:dhalai_counter/core/theme/app_theme.dart';
import 'package:dhalai_counter/screens/counter/counter_screen.dart';
import 'package:dhalai_counter/screens/setup/setup_screen.dart';
import 'package:dhalai_counter/state/counter_controller.dart';

class DhalaiApp extends StatefulWidget {
  const DhalaiApp({super.key});

  @override
  State<DhalaiApp> createState() => _DhalaiAppState();
}

class _DhalaiAppState extends State<DhalaiApp> {
  final CounterController _controller = CounterController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          if (_controller.isCountingActive) {
            return CounterScreen(controller: _controller);
          }
          return SetupScreen(controller: _controller);
        },
      ),
    );
  }
}