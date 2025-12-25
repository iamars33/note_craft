import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:note_craft/core/services/service_locator/injection_container.dart';
import 'package:note_craft/src/auth/data/models/local_user_model.dart';

class DashboardUtils {
  const DashboardUtils._();

  static Stream<LocalUserModel> userDataStream(String uid) =>
      sl<FirebaseFirestore>()
          .collection('users')
          .doc(uid)
          .snapshots()
          .map((event) => LocalUserModel.fromMap(event.data()!));
}
