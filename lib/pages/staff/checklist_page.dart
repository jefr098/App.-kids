import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../constants/colors.dart';

class ChecklistPage extends StatelessWidget {
  final String reservaId;
  const ChecklistPage({super.key, required this.reservaId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: const Text("Checklist preparación")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("checklists")
            .doc(reservaId)
            .snapshots(),
        builder: (_, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());

          final data = snap.data!.data() as Map<String, dynamic>;
          final List items = data["items"];

          return ListView(
            padding: const EdgeInsets.all(18),
            children: items.map((e) {
              return CheckboxListTile(
                value: e["done"],
                title: Text(e["titulo"]),
                onChanged: (v) {
                  e["done"] = v;
                  FirebaseFirestore.instance
                      .collection("checklists")
                      .doc(reservaId)
                      .update({"items": items});
                },
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
