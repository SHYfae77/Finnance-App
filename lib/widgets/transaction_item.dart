import 'package:flutter/material.dart';
import '../models/transaction.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItem({super.key, required this.transaction});

  // pilih ikon network berdasarkan kategori
  String _iconForCategory(String cat) {
    switch (cat.toLowerCase()) {
      case 'food':
        return 'https://cdn-icons-png.flaticon.com/512/2921/2921822.png';
      case 'travel':
        return 'https://cdn-icons-png.flaticon.com/512/201/201623.png';
      case 'health':
        return 'https://cdn-icons-png.flaticon.com/512/2966/2966484.png';
      case 'event':
        return 'https://cdn-icons-png.flaticon.com/512/747/747310.png';
      case 'income':
        return 'https://cdn-icons-png.flaticon.com/512/3388/3388787.png';
      default:
        return 'https://cdn-icons-png.flaticon.com/512/2921/2921822.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isNegative = transaction.amount.startsWith('-');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          // avatar icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.07),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Image.network(_iconForCategory(transaction.category)),
            ),
          ),
          const SizedBox(width: 12),
          // title + subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transaction.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 4),
                Text(transaction.category, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
              ],
            ),
          ),
          // amount
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                transaction.amount,
                style: TextStyle(
                  color: isNegative ? Colors.redAccent : Colors.green.shade700,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(transaction.date, style: TextStyle(fontSize: 12, color: Colors.grey.shade400)),
            ],
          ),
        ],
      ),
    );
  }
}
