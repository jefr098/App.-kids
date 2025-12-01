import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseExtrasService {
  static Stream<QuerySnapshot> obtenerExtras() {
    return FirebaseFirestore.instance.collection("extras").snapshots();
  }
}
