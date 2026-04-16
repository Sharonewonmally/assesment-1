import 'package:flutter/material.dart';
import '../models/transaction.dart';

class AddPage extends StatefulWidget {
  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  String type = 'expense';

  void saveData() {
    // VALIDASI BIAR GA ERROR
    if (titleController.text.isEmpty || amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Semua field wajib diisi")),
      );
      return;
    }

    final int amount = int.tryParse(amountController.text) ?? 0;

    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Jumlah harus lebih dari 0")),
      );
      return;
    }

    final data = TransactionModel(
      title: titleController.text,
      amount: amount,
      type: type,
      date: DateTime.now(),
    );

    // BALIKIN DATA KE HOMEPAGE
    Navigator.pop(context, data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tambah Transaksi"),
        backgroundColor: Color(0xFF0A1D56),
      ),

      backgroundColor: Color(0xFFEAF1FF),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// INPUT TITLE
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Nama Transaksi",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            /// INPUT AMOUNT
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Jumlah (Rp)",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            /// DROPDOWN TYPE
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButton<String>(
                value: type,
                isExpanded: true,
                underline: SizedBox(),
                items: [
                  DropdownMenuItem(
                    value: 'income',
                    child: Text("💰 Income"),
                  ),
                  DropdownMenuItem(
                    value: 'expense',
                    child: Text("💸 Expense"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    type = value!;
                  });
                },
              ),
            ),

            SizedBox(height: 25),

            /// BUTTON SIMPAN
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveData,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.all(15),
                  backgroundColor: Color(0xFF1E3A8A),
                ),
                child: Text(
                  "Simpan Transaksi",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}