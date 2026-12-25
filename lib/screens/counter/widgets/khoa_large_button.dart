import 'package:flutter/material.dart' hide MaterialType;
import 'package:dhalai_counter/core/constants/app_strings.dart';
import 'package:dhalai_counter/models/material_type.dart';

class KhoaLargeButton extends StatelessWidget {
  final int currentCount;
  final int targetCount;
  final bool isComplete;
  final VoidCallback onTap;

  const KhoaLargeButton({
    super.key,
    required this.currentCount,
    required this.targetCount,
    required this.isComplete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor = MaterialType.khoa.color;
    final bgColor = isComplete ? baseColor.withAlpha(115) : baseColor;

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(24),
      elevation: isComplete ? 0 : 6,
      child: InkWell(
        onTap: isComplete ? null : onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: isComplete
                ? Border.all(color: Colors.white, width: 2.5)
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    MaterialType.khoa.icon,
                    color: Colors.white,
                    size: 32,
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      MaterialType.khoa.label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '$currentCount / $targetCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 54,
                    fontWeight: FontWeight.w900,
                    height: 1.0,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0x38FFFFFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isComplete ? AppStrings.doneBadge : AppStrings.tapToCount,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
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
