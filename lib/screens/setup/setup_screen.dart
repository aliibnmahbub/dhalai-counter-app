import 'package:flutter/material.dart' hide MaterialType;
import 'package:dhalai_counter/core/constants/app_colors.dart';
import 'package:dhalai_counter/core/constants/app_strings.dart';
import 'package:dhalai_counter/models/material_type.dart';
import 'package:dhalai_counter/screens/setup/widgets/start_counting_button.dart';
import 'package:dhalai_counter/screens/setup/widgets/target_input_card.dart';
import 'package:dhalai_counter/state/counter_controller.dart';

class SetupScreen extends StatelessWidget {
  final CounterController controller;

  const SetupScreen({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppStrings.appTitle,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                AppStrings.setupHeader,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                AppStrings.setupSubHeader,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: MaterialType.values.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final material = MaterialType.values[index];
                    final value = controller.target.targetOf(material);
                    return TargetInputCard(
                      material: material,
                      value: value,
                      onChanged: (newValue) =>
                          controller.updateTarget(material, newValue),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              StartCountingButton(
                enabled: controller.target.hasAnyTarget,
                onPressed: controller.startCounting,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
