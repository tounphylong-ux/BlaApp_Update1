import 'package:flutter/material.dart';

class DateRow extends StatelessWidget {
  final DateTime selectedDate;
  final VoidCallback onPickDate;

  const DateRow({
    super.key,
    required this.selectedDate,
    required this.onPickDate,
  });
  
 @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPickDate,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              color: Colors.grey,
              size: 24,
            ),
            const SizedBox(width: 16),
            Text(
              "${selectedDate.toLocal().day}/${selectedDate.toLocal().month}/${selectedDate.toLocal().year}",
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
