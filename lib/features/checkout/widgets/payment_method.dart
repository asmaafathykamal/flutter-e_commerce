import 'package:flutter/material.dart';

class PaymentMethodWidget extends StatelessWidget {
  final String selectedMethod;
  final ValueChanged<String?> onChanged;

  const PaymentMethodWidget({
    super.key,
    required this.selectedMethod,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          RadioListTile<String>(
            value: "Cash",
            groupValue: selectedMethod,
            onChanged: onChanged,
            title: const Text("Cash on Delivery"),
          ),

          RadioListTile<String>(
            value: "Card",
            groupValue: selectedMethod,
            onChanged: onChanged,
            title: const Text("Credit Card"),
          ),
        ],
      ),
    );
  }
}