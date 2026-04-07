import 'package:fintrack_flutter/data/model/transaction_model.dart';

class GetTransactionsResponse {
  final List<TransactionModel> transactions;

  GetTransactionsResponse({required this.transactions});

  factory GetTransactionsResponse.fromJson(dynamic json) {
    return GetTransactionsResponse(
      transactions: (json as List)
          .map((e) => TransactionModel.fromJson(e))
          .toList(),
    );
  }
}
