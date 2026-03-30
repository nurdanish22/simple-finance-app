import 'package:flutter/material.dart';
import 'package:flutter_geeks/models/transaction.dart';
import 'package:provider/provider.dart';
import '../providers/transactions.dart';
import '../screens/add_transaction_screen.dart';

class TransactionList extends StatelessWidget {
  final List<Transaction> transactions;
  const TransactionList(this.transactions, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: transactions.length,
      itemBuilder: (ctx, index) {
        final tx = transactions[index];
        return Dismissible(
          key: ValueKey(tx.id),
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.red.shade700,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) {
            Provider.of<TransactionsProvider>(
              context,
              listen: false,
            ).deleteTransaction(tx.id!);
          },
          child: ListTile(
            title: Text(tx.category),
            subtitle: Text(tx.date.toLocal().toString().split(' ')[0]),
            trailing: Text('\$${tx.amount.toStringAsFixed(2)}'),
            onTap: () {
              Navigator.of(
                context,
              ).pushNamed(AddTransactionScreen.routeName, arguments: tx);
            },
          ),
        );
      },
    );
  }
}