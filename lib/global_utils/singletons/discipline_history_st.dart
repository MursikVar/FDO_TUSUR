import 'dart:collection';

import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';

class DisciplineHistoryST {
  DisciplineHistoryST._();

  static DisciplineHistoryST instance = DisciplineHistoryST._();

  static Queue<String> _history = Queue();
  static Queue<int> _initialIndex = Queue();
  void setHistory(List<String> history) {
    _history = Queue.from(history);
  }

  void setHistoryIndexes(List<int> historyIndexes) {
    _initialIndex = Queue.from(historyIndexes);
  }

  List<String> get history => _history.toList();

  List<int> get initialIndex => _initialIndex.toList();

  void addDiscipline(String discipline, int index) {
    if (_history.contains(discipline)) {
      int i = _history.toList().indexOf(discipline);
      _initialIndex.toList().removeAt(i);
      _history.remove(discipline);
    }
    if (_history.length == 5) {
      _history.removeLast();
      _initialIndex.removeLast();
    }
    _history.addFirst(discipline);
    _initialIndex.addFirst(index);
    GetStorage().write('disciplineHistory', _history.toList());
    GetStorage().write(ProjectConsts.HISTORY_INDEXES, _initialIndex.toList());
  }

  void clearHistory() {
    GetStorage().write('disciplineHistory', null);
    GetStorage().write(ProjectConsts.HISTORY_INDEXES, null);
    _history = Queue();
    _initialIndex = Queue();
  }
}
