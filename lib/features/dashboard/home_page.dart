import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final transactions = const [
    {
      "amount": 75000,
      "type": "expense",
      "category": "food",
      "note": "breakfast",
      "date": "11 Mar 2026",
    },
    {
      "amount": 150000,
      "type": "income",
      "category": "salary",
      "note": "bonus",
      "date": "10 Mar 2026",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fintrack"), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          final trx = transactions[index];
          final isExpense = trx["type"] == "expense";

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isExpense
                    ? Colors.red.shade100
                    : Colors.green.shade100,
                child: Icon(
                  isExpense ? Icons.arrow_downward : Icons.arrow_upward,
                  color: isExpense ? Colors.red : Colors.green,
                ),
              ),

              title: Text(
                trx["category"].toString().toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text(trx["note"].toString()),

              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Rp ${trx["amount"]}",
                    style: TextStyle(
                      color: isExpense ? Colors.red : Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    trx["date"].toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
