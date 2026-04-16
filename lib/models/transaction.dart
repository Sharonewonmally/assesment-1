class TransactionModel {
  String title;
  int amount;
  String type; // income / expense
  DateTime date;

  TransactionModel({
    required this.title,
    required this.amount,
    required this.type,
    required this.date,
  });
}