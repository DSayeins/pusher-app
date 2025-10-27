import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pusher_app/cores/models/transaction.dart';
import 'package:pusher_app/cores/services/transaction_service.dart';

class TransactionCreateForm extends StatefulWidget {
  const TransactionCreateForm({super.key});

  @override
  State<TransactionCreateForm> createState() => _TransactionCreateFormState();
}

class _TransactionCreateFormState extends State<TransactionCreateForm> {
  final key = GlobalKey<FormState>();
  final amountController = TextEditingController();
  final types = ['Depot', 'Retrait'];
  String? selectedType;

  @override
  void initState() {
    super.initState();
    amountController.text = '0';
    selectedType = types.first;
  }

  @override
  void dispose() {
    super.dispose();
    amountController.dispose();
  }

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
                  controller: amountController,
                  decoration: const InputDecoration(
                    labelText: "Montant",
                    border: OutlineInputBorder(),
                  ),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
                  onPressed: () async {
                    final amount = int.tryParse(amountController.text) ?? 0;
                    TransactionService.run(
                      Transaction(
                        id: 0,
                        balanceId: 1,
                        amount: amount,
                        type: selectedType ?? 'Depot',
                      ),
                    );
                    // TransactionService.test();
                    amountController.text = '0';
                    selectedType = types.first;
                    // Navigator.of(context).pop();
                  },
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
