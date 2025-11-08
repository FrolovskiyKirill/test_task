import 'package:flutter/material.dart';

class SessionRow extends StatelessWidget {
  const SessionRow({
    super.key,
    required this.customer,
    required this.amount,
  });

  final String customer;
  final int amount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(customer),
              Text(amount.toString()),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Divider(height: 1, thickness: 1, color: Colors.grey[200]),
        ),
      ],
    );
  }
}