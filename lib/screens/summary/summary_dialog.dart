import 'package:flutter/material.dart' hide MaterialType;
import 'package:dhalai_counter/core/constants/app_strings.dart';
import 'package:dhalai_counter/models/material_type.dart';
import 'package:dhalai_counter/screens/summary/widgets/summary_stat_row.dart';
import 'package:dhalai_counter/state/counter_controller.dart';

class SummaryDialog extends StatelessWidget {
  final CounterController controller;

  const SummaryDialog({
    super.key,
    required this.controller,
  });

  static Future<void> show(
    BuildContext context,
    CounterController controller,
  ) {
    return showDialog<void>(
      context: context,
      builder: (_) => SummaryDialog(controller: controller),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        AppStrings.summaryTitle,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'মোট সম্পন্ন ব্যাচ: ${controller.completedBatches} টি',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...MaterialType.values.map(
            (material) => SummaryStatRow(
              material: material,
              totalCount: controller.totalCountOf(material),
            ),
          ),
        ],
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(AppStrings.close),
        ),
      ],
    );
  }
}
