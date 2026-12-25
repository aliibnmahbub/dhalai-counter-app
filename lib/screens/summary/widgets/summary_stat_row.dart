import 'package:flutter/material.dart' hide MaterialType;
import 'package:dhalai_counter/models/material_type.dart';

class SummaryStatRow extends StatelessWidget {
  final MaterialType material;
  final int totalCount;

  const SummaryStatRow({
    super.key,
    required this.material,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: material.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              material.label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            '$totalCount টি',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: material.color,
            ),
          ),
        ],
      ),
    );
  }
}
