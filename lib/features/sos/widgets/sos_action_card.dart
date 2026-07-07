import 'package:flutter/material.dart';
import '../models/sos_action.dart';

class SosActionCard extends StatelessWidget {
  final SosAction action;

  const SosActionCard({
    super.key,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: action.color.withOpacity(0.15),
          child: Icon(
            action.icon,
            color: action.color,
          ),
        ),
        title: Text(
          action.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(action.description),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: action.onTap,
      ),
    );
  }
}