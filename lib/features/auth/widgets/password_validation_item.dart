import 'package:flutter/material.dart';

/// A widget to show a single validation criteria for passwords.
class ValidationItem extends StatelessWidget {
  /// The description of the validation rule
  final String title;

  /// Whether the rule is currently satisfied
  final bool isValid;

  const ValidationItem({super.key, required this.title, required this.isValid});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.circle_outlined,
            size: 16,
            color: isValid ? Colors.green : Colors.grey[400],
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              color: isValid ? Colors.green : Colors.grey[600],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
