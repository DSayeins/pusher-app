import 'package:flutter/material.dart';
import 'package:pusher_app/features/transaction/transaction_create_form.dart';

class TransactionScreen extends StatelessWidget {
  const TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "Liste des transactions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Spacer(),
            OutlinedButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => const TransactionCreateForm(),
                );
              },
              label: Text("Ajouter"),
              icon: Icon(Icons.add),
            ),
          ],
        ),
        SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            itemCount: 20,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text("Transaction #$index"),
                subtitle: Text("Détails de la transaction #$index"),
                trailing: Text("- \$${(index + 1) * 10}"),
              );
            },
          ),
        ),
      ],
    );
  }
}
