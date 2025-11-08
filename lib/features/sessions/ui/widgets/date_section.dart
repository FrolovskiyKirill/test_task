import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/session.dart';
import 'session_row.dart';

class DateSection extends StatelessWidget {
  const DateSection({
    super.key,
    required this.date,
    required this.sessions,
    required this.total,
  });

  final DateTime date;
  final List<Session> sessions;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 16, 0, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Date:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  DateFormat('EEEE, MMMM d, y').format(date),
                  style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Column(
                children: sessions
                    .map((session) => SessionRow(
                          customer: session.customer,
                          amount: session.amount,
                        ))
                    .toList(),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total'),
                Text(total.toString()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}