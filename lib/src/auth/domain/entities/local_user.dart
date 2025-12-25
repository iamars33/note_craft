import 'package:equatable/equatable.dart';

class LocalUser extends Equatable {
  const LocalUser({
    required this.uid,
    required this.fullName,
    required this.email,
    this.profilePic,
  });

  const LocalUser.empty()
    : this(uid: '', fullName: '', email: '', profilePic: null);

  final String uid;
  final String fullName;
  final String email;
  final String? profilePic;

  @override
  String toString() {
    return 'LocalUser{uid: $uid, fullName: $fullName}, email: $email, profilePic: $profilePic}';
  }

  @override
  List<Object?> get props => [uid, fullName, email, profilePic];
}
