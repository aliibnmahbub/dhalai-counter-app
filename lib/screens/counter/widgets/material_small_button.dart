import 'package:flutter/material.dart' hide MaterialType;
import 'package:dhalai_counter/core/constants/app_strings.dart';
import 'package:dhalai_counter/models/material_type.dart';

class MaterialSmallButton extends StatelessWidget {
  final MaterialType material;
  final int currentCount;
  final int targetCount;
  final bool isComplete;
  final VoidCallback onTap;

  const MaterialSmallButton({
    super.key,
    required this.material,
    required this.currentCount,
    required this.targetCount,
    required this.isComplete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isComplete ? material.color.withAlpha(115) : material.color;

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(20),
      elevation: isComplete ? 0 : 4,
      child: InkWell(
        onTap: isComplete ? null : onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(material.icon, color: Colors.white, size: 28),
              const SizedBox(height: 8),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  material.shortLabel,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '$currentCount / $targetCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0x38FFFFFF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isComplete ? AppStrings.doneBadge : material.unitHint,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
