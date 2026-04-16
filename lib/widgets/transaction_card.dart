import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';
import '../pages/detail_page.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel data;
  final VoidCallback onDelete;

  const TransactionCard(
    this.data, {
    required this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final rupiah =
        NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ');
    final tanggal =
        DateFormat.yMMMMd('id_ID').format(data.date);

    return Dismissible(
      key: UniqueKey(),
      onDismissed: (_) => onDelete(),

      background: Container(
        color: Colors.red,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailPage(data: data),
            ),
          );
        },

        child: Container(
          margin: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),

          child: Row(
            children: [
              /// ICON
              CircleAvatar(
                radius: 25,
                backgroundColor: data.type == 'income'
                    ? Colors.green
                    : Colors.red,
                child: Icon(
                  data.type == 'income'
                      ? Icons.arrow_downward
                      : Icons.arrow_upward,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 15),

              /// TEXT
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      tanggal,
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              /// AMOUNT
              Text(
                rupiah.format(data.amount),
                style: TextStyle(
                  color: data.type == 'income'
                      ? Colors.green
                      : Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}