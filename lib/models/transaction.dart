class Transaction {
  final String? id; // Make it nullable for add/edit operations
  final String category;
  final double amount;
  final DateTime date;

  Transaction({
    this.id,
    required this.category,
    required this.amount,
    required this.date,
  });
}