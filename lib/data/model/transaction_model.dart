class TransactionModel {
  final int id;
  final int amount;
  final String type;
  final String? category;
  final String? note;
  final String transactionDate;

  TransactionModel({
    required this.id,
    required this.amount,
    required this.type,
    this.category,
    this.note,
    required this.transactionDate,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      amount: json['amount'],
      type: json['type'],
      category: json['category'],
      note: json['note'],
      transactionDate: json['transaction_date'],
    );
  }
}
