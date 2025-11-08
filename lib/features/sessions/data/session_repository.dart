import '../models/session.dart';

class SessionRepository {
  Future<List<Session>> fetch() {
    return Future.delayed(const Duration(seconds: 1), () {
      return [
        Session(DateTime(2025, 7, 1), 'Customer A', 100),
        Session(DateTime(2025, 7, 1), 'Customer B', 200),
        Session(DateTime(2025, 7, 1), 'Customer C', 300),
        Session(DateTime(2025, 7, 2), 'Customer D', 400),
        Session(DateTime(2025, 7, 2), 'Customer E', 500),
        Session(DateTime(2025, 7, 2), 'Customer F', 600),
        Session(DateTime(2025, 7, 2), 'Customer A', 700),
        Session(DateTime(2025, 7, 3), 'Customer B', 800),
      ];
    });
  }
}