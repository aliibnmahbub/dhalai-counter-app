import 'package:flutter/material.dart' hide MaterialType;
import 'package:dhalai_counter/core/constants/app_colors.dart';
import 'package:dhalai_counter/core/constants/app_strings.dart';
import 'package:dhalai_counter/core/utils/feedback_helper.dart';
import 'package:dhalai_counter/models/material_type.dart';
import 'package:dhalai_counter/screens/counter/widgets/batch_header_card.dart';
import 'package:dhalai_counter/screens/counter/widgets/counter_action_bar.dart';
import 'package:dhalai_counter/screens/counter/widgets/material_button_grid.dart';
import 'package:dhalai_counter/screens/summary/summary_dialog.dart';
import 'package:dhalai_counter/state/counter_controller.dart';
import 'package:dhalai_counter/widgets/confirm_dialog.dart';

class CounterScreen extends StatelessWidget {
  final CounterController controller;

  const CounterScreen({
    super.key,
    required this.controller,
  });

  void _handleMaterialTap(BuildContext context, MaterialType material) {
    final previousBatch = controller.currentBatch;
    final result = controller.tapMaterial(material);

    switch (result) {
      case TapResult.counted:
        FeedbackHelper.onTapCount();
      case TapResult.batchCompleted:
        FeedbackHelper.onBatchComplete();
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                '$previousBatch নম্বর ব্যাচ কমপ্লিট! ${controller.currentBatch} নম্বর ব্যাচ শুরু হয়েছে।',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              backgroundColor: AppColors.successGreen,
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
            ),
          );
      case TapResult.alreadyFull:
      case TapResult.ignored:
        FeedbackHelper.onAlreadyFull();
    }
  }

  Future<void> _handleReset(BuildContext context) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: AppStrings.resetConfirmTitle,
      message: AppStrings.resetConfirmMessage,
    );
    if (confirmed) {
      controller.resetAll();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppStrings.appTitle,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: AppStrings.summaryTitle,
            icon: const Icon(Icons.bar_chart_rounded),
            onPressed: () => SummaryDialog.show(context, controller),
          ),
          IconButton(
            tooltip: AppStrings.editTargetsTitle,
            icon: const Icon(Icons.tune_rounded),
            onPressed: controller.openSetupToEdit,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              BatchHeaderCard(
                currentBatch: controller.currentBatch,
                completedBatches: controller.completedBatches,
                collectedInBatch: controller.currentBatchCollectedTotal,
                totalPerBatch: controller.target.totalItemsPerBatch,
              ),
              const SizedBox(height: 14),
              Expanded(
                child: MaterialButtonGrid(
                  controller: controller,
                  onMaterialTap: (material) =>
                      _handleMaterialTap(context, material),
                ),
              ),
              const SizedBox(height: 14),
              CounterActionBar(
                canUndo: controller.canUndo,
                onUndo: controller.undoLastTap,
                onReset: () => _handleReset(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
