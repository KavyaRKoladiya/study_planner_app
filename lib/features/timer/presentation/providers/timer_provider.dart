import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../data/timer_local_data_source.dart';
import '../../domain/models/study_session.dart';

class TimerProvider extends ChangeNotifier {
  TimerProvider(this._dataSource);

  final TimerLocalDataSource _dataSource;

  Timer? _ticker;
  String _subject = 'General';
  int _elapsedSeconds = 0;
  bool _running = false;
  DateTime? _startedAt;
  List<StudySession> _history = const [];

  String get subject => _subject;
  int get elapsedSeconds => _elapsedSeconds;
  bool get isRunning => _running;
  List<StudySession> get history => _history;

  Map<String, int> get secondsBySubject {
    final map = <String, int>{};
    for (final session in _history) {
      map[session.subject] = (map[session.subject] ?? 0) + session.durationSeconds;
    }
    return map;
  }

  void setSubject(String subject) {
    _subject = subject;
    notifyListeners();
  }

  Future<void> loadHistory() async {
    _history = await _dataSource.loadSessions();
    notifyListeners();
  }

  void start() {
    if (_running) return;
    _running = true;
    _startedAt ??= DateTime.now();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      _elapsedSeconds += 1;
      notifyListeners();
    });
    notifyListeners();
  }

  void pause() {
    _running = false;
    _ticker?.cancel();
    notifyListeners();
  }

  Future<void> stop() async {
    pause();
    if (_elapsedSeconds <= 0) return;
    await _dataSource.saveSession(
      StudySession(
        subject: _subject,
        durationSeconds: _elapsedSeconds,
        startedAt: _startedAt ?? DateTime.now(),
      ),
    );
    _elapsedSeconds = 0;
    _startedAt = null;
    await loadHistory();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
