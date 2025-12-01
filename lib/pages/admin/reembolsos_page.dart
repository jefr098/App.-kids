import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../constants/colors.dart';

class ReembolsosPage extends StatelessWidget {
  const ReembolsosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: const Text("Reembolsos")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("reembolsos").snapshots(),
        builder: (_, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          return ListView(
            padding: const EdgeInsets.all(18),
            children: snapshot.data!.docs.map((doc) {
              final d = doc.data() as Map<String, dynamic>;
              return Card(
                child: ListTile(
                  title: Text("Reserva: ${d['idReserva']}"),
                  subtitle: Text("Monto: S/. ${d['monto']}"),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
