import 'dart:collection';
import 'package:flutter/material.dart';
import '../data/session_repository.dart';
import '../models/session.dart';

class SessionViewModel extends ChangeNotifier {
  final SessionRepository _repository;

  SessionViewModel({required SessionRepository repository}) : _repository = repository;

  bool _isLoading = false;
  Map<DateTime, List<Session>> _groupedSessions = {};
  String? _error;

  bool get isLoading => _isLoading;
  Map<DateTime, List<Session>> get groupedSessions => _groupedSessions;
  String? get error => _error;

  Future<void> fetchSessions() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final sessions = await _repository.fetch();
      final grouped = LinkedHashMap<DateTime, List<Session>>(
        equals: (a, b) => a.isAtSameMomentAs(b),
        hashCode: (key) => key.hashCode,
      );

      for (final session in sessions) {
        final dateKey = DateTime(session.date.year, session.date.month, session.date.day);
        if (!grouped.containsKey(dateKey)) {
          grouped[dateKey] = [];
        }
        grouped[dateKey]!.add(session);
      }
      _groupedSessions = grouped;

    } catch (e) {
      _error = "Failed to load sessions: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  int getTotalForDate(DateTime date) {
    if (!_groupedSessions.containsKey(date)) return 0;
    return _groupedSessions[date]!.map((s) => s.amount).reduce((a, b) => a + b);
  }
}