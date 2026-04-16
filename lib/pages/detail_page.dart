import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';

class DetailPage extends StatelessWidget {
  final TransactionModel data;

  DetailPage({required this.data});

  @override
  Widget build(BuildContext context) {
    /// ===== NUMBER FORMAT =====
    var rupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ');
    var decimal = NumberFormat.decimalPattern('id_ID');
    var percent = NumberFormat.percentPattern();
    var compact = NumberFormat.compact(locale: 'id_ID');

    /// TAMBAHAN API 🔥
    var scientific = NumberFormat.scientificPattern();
    var simpleCurrency = NumberFormat.simpleCurrency(locale: 'id_ID');
    var compactLong = NumberFormat.compactLong(locale: 'id_ID');

    /// ===== DATE FORMAT =====
    var fullDate = DateFormat.yMMMMEEEEd('id_ID').format(data.date);
    var shortDate = DateFormat.yMd('id_ID').format(data.date);
    var time = DateFormat.Hm().format(data.date);
    var month = DateFormat.yMMMM('id_ID').format(data.date);
    var dayOnly = DateFormat.EEEE('id_ID').format(data.date);

    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Transaksi"),
        backgroundColor: Color(0xFF0A1D56),
      ),
      backgroundColor: Color(0xFFEAF1FF),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [

              /// ===== HEADER CARD =====
              Container(
                width: double.infinity,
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
                      data.title,
                      style: TextStyle(color: Colors.white70),
                    ),
                    SizedBox(height: 10),
                    Text(
                      rupiah.format(data.amount),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              /// ===== FORMAT ANGKA =====
              _section(
                "Format Angka",
                [
                  _item("Currency", rupiah.format(data.amount)),
                  _item("Decimal", decimal.format(data.amount)),
                  _item("Percent", percent.format(0.75)),
                  _item("Compact", compact.format(data.amount)),

                  /// TAMBAHAN API
                  _item("Scientific", scientific.format(data.amount)),
                  _item("Simple Currency", simpleCurrency.format(data.amount)),
                  _item("Compact Long", compactLong.format(data.amount)),
                ],
              ),

              SizedBox(height: 15),

              /// ===== FORMAT TANGGAL =====
              _section(
                "Format Tanggal",
                [
                  _item("Full Date", fullDate),
                  _item("Short Date", shortDate),
                  _item("Time", time),
                  _item("Month", month),
                  _item("Day Only", dayOnly),
                ],
              ),

              SizedBox(height: 15),

              /// ===== EXTRA =====
              _section(
                "Extra",
                [
                  _item("Approx", compact.format(data.amount)),
                  _item("With Symbol", rupiah.format(data.amount)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ===== WIDGET SECTION =====
  Widget _section(String title, List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16)),
          Divider(),
          ...children,
        ],
      ),
    );
  }

  /// ===== ITEM ROW =====
  Widget _item(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}