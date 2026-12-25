import 'package:flutter/material.dart';
import 'package:dhalai_counter/core/constants/app_colors.dart';
import 'package:dhalai_counter/core/constants/app_strings.dart';

enum MaterialType {
  khoa,
  balu,
  motaLalBalu,
  cement,
}

extension MaterialTypeExtension on MaterialType {
  String get label {
    switch (this) {
      case MaterialType.khoa:
        return 'খোয়া (Khoa)';
      case MaterialType.balu:
        return 'বালু (Balu)';
      case MaterialType.motaLalBalu:
        return 'মোটা লাল বালু';
      case MaterialType.cement:
        return 'সিমেন্ট (Cement)';
    }
  }

  String get shortLabel {
    switch (this) {
      case MaterialType.khoa:
        return 'খোয়া';
      case MaterialType.balu:
        return 'বালু';
      case MaterialType.motaLalBalu:
        return 'লাল বালু';
      case MaterialType.cement:
        return 'সিমেন্ট';
    }
  }

  Color get color {
    switch (this) {
      case MaterialType.khoa:
        return AppColors.khoaBrickRed;
      case MaterialType.balu:
        return AppColors.baluAmber;
      case MaterialType.motaLalBalu:
        return AppColors.motaBaluBrown;
      case MaterialType.cement:
        return AppColors.cementBlue;
    }
  }

  IconData get icon {
    switch (this) {
      case MaterialType.khoa:
        return Icons.hexagon_outlined;
      case MaterialType.balu:
        return Icons.grain;
      case MaterialType.motaLalBalu:
        return Icons.landscape;
      case MaterialType.cement:
        return Icons.inventory_2_outlined;
    }
  }

  String get unitHint {
    switch (this) {
      case MaterialType.khoa:
        return AppStrings.tapToCount;
      case MaterialType.balu:
      case MaterialType.motaLalBalu:
      case MaterialType.cement:
        return 'ক্লিক করুন';
    }
  }
}