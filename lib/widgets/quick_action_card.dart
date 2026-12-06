import 'package:flutter/material.dart';
import '../models/dashboard_data.dart';

class QuickActionCard extends StatelessWidget {
  final QuickActionItem action;

  const QuickActionCard({super.key, required this.action});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: action.bgColor,
              child: Icon(
                action.icon,
                color: action.iconColor,
                size: 24,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              action.title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E2235),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
