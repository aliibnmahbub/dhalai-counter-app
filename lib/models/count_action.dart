import 'package:dhalai_counter/models/material_type.dart';

class CountAction {
  final MaterialType material;
  final int batchNumber;
  final bool completedBatch;

  const CountAction({
    required this.material,
    required this.batchNumber,
    required this.completedBatch,
  });
}