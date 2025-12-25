import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/auth/domain/entities/local_user.dart';

class LocalUserModel extends LocalUser {
  const LocalUserModel({
    required super.uid,
    required super.fullName,
    required super.email,
    super.profilePic,
  });

  const LocalUserModel.empty() : this(uid: '', fullName: '', email: '');

  LocalUserModel.fromMap(Msd map)
    : super(
        uid: map['uid'] as String,
        fullName: map['fullName'] as String,
        email: map['email'] as String,
        profilePic: map['profilePic'] as String?,
      );

  LocalUserModel copyWith({
    String? uid,
    String? fullName,
    String? email,

    String? profilePic,
  }) {
    return LocalUserModel(
      uid: uid ?? this.uid,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      profilePic: profilePic ?? this.profilePic,
    );
  }

  Msd toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'profilePic': profilePic,
    };
  }
}
