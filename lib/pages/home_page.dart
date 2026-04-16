import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';
import '../widgets/transaction_card.dart';
import 'add_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int saldo = 1500000;
  
  @override
void initState() {
  super.initState();

  transactions = [
    TransactionModel(
      title: "Gaji Bulanan",
      amount: 3000000,
      type: "income",
      date: DateTime.now(),
    ),
    TransactionModel(
      title: "Makan",
      amount: 50000,
      type: "expense",
      date: DateTime.now(),
    ),
    TransactionModel(
      title: "Transport",
      amount: 20000,
      type: "expense",
      date: DateTime.now(),
    ),
  ];
}

  List<TransactionModel> transactions = [];

  @override
  Widget build(BuildContext context) {
    var rupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ');

    return Scaffold(
      appBar: AppBar(
        title: Text("Finance Tracker"),
        backgroundColor: Color(0xFF0A1D56),
      ),

      backgroundColor: Color(0xFFEAF1FF),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => AddPage()),
);

if (result != null && result is TransactionModel) {
  setState(() {
    transactions.add(result);

    if (result.type == 'income') {
      saldo += result.amount;
    } else {
      saldo -= result.amount;
    }
  });
}
        },
        child: Icon(Icons.add),
      ),

      body: Column(
        children: [
          /// 💰 SALDO CARD
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Text(
                  "Total Saldo",
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 10),
                Text(
                  rupiah.format(saldo),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          /// 📋 LIST TRANSAKSI
          Expanded(
            child: transactions.isEmpty
                ? Center(
                    child: Text(
                      "Belum ada transaksi",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: transactions.length,
                    itemBuilder: (context, index) {
                      return TransactionCard(
                        transactions[index],
                        onDelete: () {
                          setState(() {
                            var item = transactions[index];

                            if (item.type == 'income') {
                              saldo -= item.amount;
                            } else {
                              saldo += item.amount;
                            }

                            transactions.removeAt(index);
                          });
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}