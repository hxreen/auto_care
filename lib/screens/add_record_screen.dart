import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/record_model.dart';

class AddRecordScreen extends StatefulWidget {
  const AddRecordScreen({super.key});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _cost = TextEditingController();
  String _type = 'Fuel';
  DateTime _selectedDate = DateTime.now();

  Future<void> _addRecord() async {
    if (!_formKey.currentState!.validate()) return;

    final record = RecordModel(
      id: '',
      type: _type,
      description: _description.text,
      cost: double.parse(_cost.text),
      date: _selectedDate,
    );

    await FirebaseFirestore.instance.collection('records').add(record.toMap());
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Record Added!")));

    _description.clear();
    _cost.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Add Record",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _type,
              items: const [
                DropdownMenuItem(value: "Fuel", child: Text("Fuel")),
                DropdownMenuItem(value: "Service", child: Text("Service")),
              ],
              onChanged: (value) => setState(() => _type = value!),
              decoration: const InputDecoration(labelText: "Type"),
            ),
            TextFormField(
              controller: _description,
              decoration: const InputDecoration(labelText: "Description"),
              validator: (value) =>
                  value!.isEmpty ? "Please enter a description" : null,
            ),
            TextFormField(
              controller: _cost,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Cost (\$)"),
              validator: (value) =>
                  value!.isEmpty ? "Please enter a cost" : null,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text("Date: ${DateFormat.yMMMd().format(_selectedDate)}"),
                const Spacer(),
                ElevatedButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) setState(() => _selectedDate = picked);
                    },
                    child: const Text("Pick Date"))
              ],
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: _addRecord,
                icon: const Icon(Icons.save),
                label: const Text("Save Record"),
              ),
            )
          ],
        ),
      ),
    );
  }
}