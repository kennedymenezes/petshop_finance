import 'package:flutter/material.dart';
import '../enums/payment_method.dart';

class PaymentMethodBadge extends StatelessWidget {
  final PaymentMethod method;

  const PaymentMethodBadge({super.key, required this.method});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: method.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(method.icon, size: 14, color: method.color),
          const SizedBox(width: 4),
          Text(
            method.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: method.color,
            ),
          ),
        ],
      ),
    );
  }
}
