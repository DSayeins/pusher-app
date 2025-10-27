import 'package:flutter/material.dart';

class TransactionCreateForm extends StatefulWidget {
  const TransactionCreateForm({super.key});

  @override
  State<TransactionCreateForm> createState() => _TransactionCreateFormState();
}

class _TransactionCreateFormState extends State<TransactionCreateForm> {
  final types = ['Dépôt', 'Retrait'];
  String? selectedType;

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      title: const Text("Créer une nouvelle transaction"),
      contentPadding: const EdgeInsets.all(16),
      children: [
        SizedBox(
          child: Form(
            child: Column(
              children: [
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Montant",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 12),
                DropdownButtonFormField(
                  initialValue: selectedType,
                  items: types.map((type) {
                    return DropdownMenuItem(value: type, child: Text(type));
                  }).toList(),
                  onChanged: (value) {},
                  decoration: InputDecoration(
                    labelText: "Type de transaction",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Créer la transaction"),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
