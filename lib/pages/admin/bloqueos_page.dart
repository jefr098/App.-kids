import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../constants/colors.dart';

class BloqueosPage extends StatefulWidget {
  const BloqueosPage({super.key});

  @override
  State<BloqueosPage> createState() => _BloqueosPageState();
}

class _BloqueosPageState extends State<BloqueosPage> {
  DateTime fecha = DateTime.now();
  String franja = "Mañana 9am-1pm";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: const Text("Bloquear franjas")),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            CalendarDatePicker(
              firstDate: DateTime.now(),
              lastDate: DateTime(2030),
              initialDate: fecha,
              onDateChanged: (value) => setState(() => fecha = value),
            ),
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: franja,
              items: [
                "Mañana 9am-1pm",
                "Tarde 2pm-6pm",
                "Noche 7pm-11pm"
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (value) => setState(() => franja = value!),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(250, 48)),
              onPressed: () async {
                await FirebaseFirestore.instance.collection("bloqueos").add({
                  "fecha": fecha,
                  "franja": franja,
                  "creadoEn": DateTime.now(),
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("✔ Franja bloqueada")),
                );
              },
              child: const Text("Guardar bloqueo"),
            )
          ],
        ),
      ),
    );
  }
}
