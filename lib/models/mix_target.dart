import 'package:dhalai_counter/models/material_type.dart';

class MixTarget {
  final Map<MaterialType, int> targets;

  const MixTarget(this.targets);

  factory MixTarget.defaults() {
    return const MixTarget({
      MaterialType.khoa: 2,
      MaterialType.balu: 1,
      MaterialType.motaLalBalu: 2,
      MaterialType.cement: 1,
    });
  }

  int targetOf(MaterialType type) => targets[type] ?? 0;

  bool get hasAnyTarget => targets.values.any((value) => value > 0);

  int get totalItemsPerBatch =>
      targets.values.fold(0, (sum, value) => sum + value);

  MixTarget copyWithMaterial(MaterialType type, int value) {
    final updated = Map<MaterialType, int>.from(targets);
    updated[type] = value.clamp(0, 99);
    return MixTarget(updated);
  }
}