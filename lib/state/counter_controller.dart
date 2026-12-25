import 'package:flutter/foundation.dart';
import 'package:dhalai_counter/models/count_action.dart';
import 'package:dhalai_counter/models/material_type.dart';
import 'package:dhalai_counter/models/mix_target.dart';

enum TapResult {
  counted,
  batchCompleted,
  alreadyFull,
  ignored,
}

class CounterController extends ChangeNotifier {
  MixTarget _target = MixTarget.defaults();
  bool _isCountingActive = false;
  int _currentBatch = 1;
  int _completedBatches = 0;

  final Map<MaterialType, int> _currentCounts = {
    for (final m in MaterialType.values) m: 0,
  };

  final Map<MaterialType, int> _totalCounts = {
    for (final m in MaterialType.values) m: 0,
  };

  final List<CountAction> _history = [];

  MixTarget get target => _target;
  bool get isCountingActive => _isCountingActive;
  int get currentBatch => _currentBatch;
  int get completedBatches => _completedBatches;
  bool get canUndo => _history.isNotEmpty;

  int currentCountOf(MaterialType type) => _currentCounts[type] ?? 0;
  int totalCountOf(MaterialType type) => _totalCounts[type] ?? 0;

  int get currentBatchCollectedTotal =>
      _currentCounts.values.fold(0, (sum, value) => sum + value);

  bool isMaterialComplete(MaterialType type) {
    final targetVal = _target.targetOf(type);
    if (targetVal <= 0) return true;
    return currentCountOf(type) >= targetVal;
  }

  void updateTarget(MaterialType type, int newValue) {
    _target = _target.copyWithMaterial(type, newValue);
    notifyListeners();
  }

  void startCounting() {
    if (!_target.hasAnyTarget) return;
    _isCountingActive = true;
    notifyListeners();
  }

  void openSetupToEdit() {
    for (final m in MaterialType.values) {
      _currentCounts[m] = 0;
    }
    _history.clear();
    _isCountingActive = false;
    notifyListeners();
  }

  TapResult tapMaterial(MaterialType type) {
    final targetVal = _target.targetOf(type);
    if (targetVal <= 0) return TapResult.ignored;

    final currentVal = currentCountOf(type);
    if (currentVal >= targetVal) return TapResult.alreadyFull;

    _currentCounts[type] = currentVal + 1;
    _totalCounts[type] = totalCountOf(type) + 1;

    final batchDone = MaterialType.values.every(
      (m) => currentCountOf(m) >= _target.targetOf(m),
    );

    _history.add(
      CountAction(
        material: type,
        batchNumber: _currentBatch,
        completedBatch: batchDone,
      ),
    );

    if (batchDone) {
      _completedBatches += 1;
      _currentBatch += 1;
      for (final m in MaterialType.values) {
        _currentCounts[m] = 0;
      }
      notifyListeners();
      return TapResult.batchCompleted;
    }

    notifyListeners();
    return TapResult.counted;
  }

  bool undoLastTap() {
    if (_history.isEmpty) return false;
    final last = _history.removeLast();

    if (last.completedBatch) {
      _currentBatch = last.batchNumber;
      _completedBatches = (_completedBatches - 1).clamp(0, 999999);
      for (final m in MaterialType.values) {
        _currentCounts[m] = _target.targetOf(m);
      }
      _currentCounts[last.material] =
          (_target.targetOf(last.material) - 1).clamp(0, 999999);
    } else {
      _currentCounts[last.material] =
          (currentCountOf(last.material) - 1).clamp(0, 999999);
    }

    _totalCounts[last.material] =
        (totalCountOf(last.material) - 1).clamp(0, 999999);

    notifyListeners();
    return true;
  }

  void resetAll() {
    _currentBatch = 1;
    _completedBatches = 0;
    for (final m in MaterialType.values) {
      _currentCounts[m] = 0;
      _totalCounts[m] = 0;
    }
    _history.clear();
    notifyListeners();
  }
}
