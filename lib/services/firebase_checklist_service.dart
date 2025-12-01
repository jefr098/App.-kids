import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseChecklistService {
  static Future<void> updateChecklist(String id, List items) async {
    await FirebaseFirestore.instance.collection("checklists").doc(id).update({
      "items": items,
    });
  }
}
