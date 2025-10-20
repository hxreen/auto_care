import 'package:hive/hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'record_model.g.dart';

@HiveType(typeId: 0)
class RecordModel extends HiveObject {
  @HiveField(0)
  String vehicle;

  @HiveField(1)
  String type; // "Fuel" or "Service"

  @HiveField(2)
  double amount;

  @HiveField(3)
  DateTime date;

  @HiveField(4)
  String notes;

  RecordModel({
    required this.vehicle,
    required this.type,
    required this.amount,
    required this.date,
    required this.notes,
  });

  // Convert Hive model to Firestore Map
  Map<String, dynamic> toFirestore() => {
        'vehicle': vehicle,
        'type': type,
        'amount': amount,
        'date': Timestamp.fromDate(date),
        'notes': notes,
      };

  // Create model from Firestore
  factory RecordModel.fromFirestore(Map<String, dynamic> map) {
    return RecordModel(
      vehicle: map['vehicle'] ?? '',
      type: map['type'] ?? '',
      amount: (map['amount'] ?? map['cost'] ?? 0).toDouble(),
      date: (map['date'] as Timestamp).toDate(),
      notes: map['notes'] ?? '',
    );
    }
}