import 'dart:math';
import '../models/session.dart';

class SessionRepository {
  Future<List<Session>> fetch() {
    
    final random = Random();
    final List<Session> generatedSessions = [];

    const int numberOfDays = 50; 
    const int maxSessionsPerDay = 15;
    const int minSessionsPerDay = 3;
    const int customerPoolSize = 200;

    final customerNames = List.generate(customerPoolSize, (i) => 'Customer ${i + 1}');
    final today = DateTime.now();

    for (int i = 0; i < numberOfDays; i++) {
      final date = today.subtract(Duration(days: i));
      final sessionsCount = random.nextInt(maxSessionsPerDay - minSessionsPerDay + 1) + minSessionsPerDay;

      for (int j = 0; j < sessionsCount; j++) {
        final customer = customerNames[random.nextInt(customerNames.length)];
        final amount = (random.nextInt(20) + 1) * 50;

        generatedSessions.add(Session(date, customer, amount));
      }
    }

    return Future.value(generatedSessions);
  }
}