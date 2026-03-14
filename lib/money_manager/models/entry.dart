enum EntryType { income, expense }

class Entry {
  final String id;
  final EntryType type;
  final double amount;
  final String categoryId;
  final DateTime date;
  final String? note;

  const Entry({
    required this.id,
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.date,
    this.note,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'type': type.name,
        'amount': amount,
        'categoryId': categoryId,
        'date': date.toIso8601String(),
        'note': note,
      };

  factory Entry.fromMap(Map<String, dynamic> map) => Entry(
        id: map['id'] as String,
        type: EntryType.values.byName(map['type'] as String),
        amount: (map['amount'] as num).toDouble(),
        categoryId: map['categoryId'] as String,
        date: DateTime.parse(map['date'] as String),
        note: map['note'] as String?,
      );
}
