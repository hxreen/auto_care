import 'package:cloud_firestore/cloud_firestore.dart';

class RecordModel {
  String id;
  String type; // "Fuel" or "Service"
  String description;
  double cost;
  DateTime date;

  RecordModel({
    required this.id,
    required this.type,
    required this.description,
    required this.cost,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'description': description,
      'cost': cost,
      'date': Timestamp.fromDate(date),
    };
  }

  static RecordModel fromSnapshot(DocumentSnapshot snap) {
    final data = snap.data() as Map<String, dynamic>;
    return RecordModel(
      id: snap.id,
      type: data['type'] ?? '',
      description: data['description'] ?? '',
      cost: (data['cost'] ?? 0).toDouble(),
      date: (data['date'] as Timestamp).toDate(),
    );
  }
}