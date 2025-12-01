import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseReservaService {
  static FirebaseFirestore db = FirebaseFirestore.instance;

  static Future<void> crearReserva(DateTime fecha, String franja) async {
    await db.collection("reservas").add({
      "uidCliente": FirebaseAuth.instance.currentUser!.uid,
      "fecha": fecha,
      "franja": franja,
      "estado": "pendiente",
      "extras": [],
      "contratoURL": null,
      "creadoEn": DateTime.now()
    });
  }

  static Future<String> subirContrato(File file, String idReserva) async {
    final ref = FirebaseStorage.instance.ref("contratos/$idReserva.pdf");
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }
}
