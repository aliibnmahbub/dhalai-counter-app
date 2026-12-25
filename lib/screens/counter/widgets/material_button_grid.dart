import 'package:flutter/material.dart' hide MaterialType;
import 'package:dhalai_counter/models/material_type.dart';
import 'package:dhalai_counter/screens/counter/widgets/khoa_large_button.dart';
import 'package:dhalai_counter/screens/counter/widgets/material_small_button.dart';
import 'package:dhalai_counter/state/counter_controller.dart';

class MaterialButtonGrid extends StatelessWidget {
  final CounterController controller;
  final ValueChanged<MaterialType> onMaterialTap;

  const MaterialButtonGrid({
    super.key,
    required this.controller,
    required this.onMaterialTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // খোয়া বাটনটি সবার উপরে ও সবচেয়ে বড়
        Expanded(
          flex: 5,
          child: KhoaLargeButton(
            currentCount: controller.currentCountOf(MaterialType.khoa),
            targetCount: controller.target.targetOf(MaterialType.khoa),
            isComplete: controller.isMaterialComplete(MaterialType.khoa),
            onTap: () => onMaterialTap(MaterialType.khoa),
          ),
        ),
        const SizedBox(height: 12),
        // নিচে বাকি ৩টি ভিন্ন কালারের বাটন
        Expanded(
          flex: 4,
          child: Row(
            children: [
              Expanded(
                child: MaterialSmallButton(
                  material: MaterialType.balu,
                  currentCount: controller.currentCountOf(MaterialType.balu),
                  targetCount: controller.target.targetOf(MaterialType.balu),
                  isComplete: controller.isMaterialComplete(MaterialType.balu),
                  onTap: () => onMaterialTap(MaterialType.balu),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: MaterialSmallButton(
                  material: MaterialType.motaLalBalu,
                  currentCount:
                      controller.currentCountOf(MaterialType.motaLalBalu),
                  targetCount:
                      controller.target.targetOf(MaterialType.motaLalBalu),
                  isComplete:
                      controller.isMaterialComplete(MaterialType.motaLalBalu),
                  onTap: () => onMaterialTap(MaterialType.motaLalBalu),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: MaterialSmallButton(
                  material: MaterialType.cement,
                  currentCount: controller.currentCountOf(MaterialType.cement),
                  targetCount: controller.target.targetOf(MaterialType.cement),
                  isComplete:
                      controller.isMaterialComplete(MaterialType.cement),
                  onTap: () => onMaterialTap(MaterialType.cement),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
