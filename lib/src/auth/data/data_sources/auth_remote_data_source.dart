import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:note_craft/core/errors/exceptions.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/auth/data/models/local_user_model.dart';

abstract class AuthRemoteDataSource {
  Future<void> forgotPassword({required String email});

  Future<LocalUserModel> signUp({
    required String fullName,
    required String email,
    required String password,
  });

  Future<LocalUserModel> signIn({
    required String email,
    required String password,
  });

  Future<void> signOut();

  Stream<LocalUserModel?> authStateChanges();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({
    required FirebaseAuth authClient,
    required FirebaseFirestore cloudStorageClient,
    // required FirebaseStorage dbClient,
  }) : _authClient = authClient,
       _cloudStorageClient = cloudStorageClient;
  //  _dbClient = dbClient;

  final FirebaseAuth _authClient;
  final FirebaseFirestore _cloudStorageClient;
  // final FirebaseStorage _dbClient;

  CollectionReference<Msd> get _usersRef =>
      _cloudStorageClient.collection('users');

  @override
  Future<void> forgotPassword({required String email}) async {
    try {
      await _authClient.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw ServerException(
        message: e.message ?? 'Error Occurred',
        statusCode: e.code,
      );
    } catch (e, s) {
      debugPrintStack(stackTrace: s);
      throw ServerException(message: e.toString(), statusCode: '505');
    }
  }

  @override
  Future<LocalUserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _authClient.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = result.user;
      if (user == null) {
        throw const ServerException(
          message: 'Please try again later',
          statusCode: 'Unknown Error',
        );
      }

      final userDoc = await _usersRef.doc(user.uid).get();
      if (userDoc.exists) {
        return LocalUserModel.fromMap(userDoc.data()!);
      }

      final model = LocalUserModel(
        uid: user.uid,
        fullName: user.displayName ?? '',
        email: user.email ?? email,
        profilePic: user.photoURL,
      );
      await _usersRef.doc(user.uid).set(model.toMap());
      return model;
    } on FirebaseAuthException catch (e) {
      throw ServerException(
        message: e.message ?? 'Error Occurred',
        statusCode: e.code,
      );
    } on ServerException {
      rethrow;
    } catch (e, s) {
      debugPrintStack(stackTrace: s);
      throw ServerException(message: e.toString(), statusCode: '505');
    }
  }

  @override
  Future<LocalUserModel> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _authClient.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user;
      final model = LocalUserModel(
        uid: user!.uid,
        fullName: fullName,
        email: user.email ?? email,
        profilePic: user.photoURL,
      );
      await _usersRef.doc(user.uid).set(model.toMap());
      return model;
    } on FirebaseAuthException catch (e) {
      throw ServerException(
        message: e.message ?? 'Error Occurred',
        statusCode: e.code,
      );
    } on ServerException {
      rethrow;
    } catch (e, s) {
      debugPrintStack(stackTrace: s);
      throw ServerException(message: e.toString(), statusCode: '505');
    }
  }

  @override
  Stream<LocalUserModel?> authStateChanges() {
    return _authClient.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      final userDoc = await _usersRef.doc(user.uid).get();
      if (!userDoc.exists) {
        final model = LocalUserModel(
          uid: user.uid,
          fullName: user.displayName ?? '',
          email: user.email ?? '',
          profilePic: user.photoURL,
        );
        await _usersRef.doc(user.uid).set(model.toMap());
        return model;
      }
      return LocalUserModel.fromMap(userDoc.data()!);
    });
  }

  @override
  Future<void> signOut() async => _authClient.signOut();

  // @override
  // Future<void> updateUser({
  //   required UpdateUserAction action,
  //   required dynamic userData,
  // }) async {
  //   try {
  //     switch (action) {
  //       case UpdateUserAction.email:
  //         await _authClient.currentUser
  //             ?.verifyBeforeUpdateEmail(userData as String);
  //         await _updateUserData({'email': userData});
  //       case UpdateUserAction.displayName:
  //         await _authClient.currentUser?.updateDisplayName(userData as String);
  //         await _updateUserData({'fullName': userData});
  //       case UpdateUserAction.profilePic:
  //         final ref = _dbClient
  //             .ref()
  //             .child('profile_pic/${_authClient.currentUser?.uid}');
  //         await ref.putFile(userData as File);
  //         final url = await ref.getDownloadURL();
  //         await _authClient.currentUser?.updatePhotoURL(url);
  //         await _updateUserData({'profilePic': url});
  //       case UpdateUserAction.password:
  //         if (_authClient.currentUser?.email == null) {
  //           throw const ServerException(
  //             message: 'User does not exist',
  //             statusCode: 'Insufficient Permission',
  //           );
  //         }
  //         final newData = jsonDecode(userData as String) as DataMap;
  //         await _authClient.currentUser?.reauthenticateWithCredential(
  //           EmailAuthProvider.credential(
  //             email: _authClient.currentUser!.email!,
  //             password: newData['oldPassword'] as String,
  //           ),
  //         );
  //         await _authClient.currentUser?.updatePassword(
  //           newData['newPassword'] as String,
  //         );
  //       case UpdateUserAction.bio:
  //         await _updateUserData({'bio': userData as String});
  //     }
  //   } on FirebaseException catch (e) {
  //     throw ServerException(
  //       message: e.message ?? 'Error Occurred',
  //       statusCode: e.code,
  //     );
  //   } on ServerException {
  //     rethrow;
  //   } catch (e, s) {
  //     debugPrintStack(stackTrace: s);
  //     throw ServerException(
  //       message: e.toString(),
  //       statusCode: '505',
  //     );
  //   }
  // }

  // Future<DocumentSnapshot<DataMap>> _getUserData(String uid) {
  //   return _cloudStorageClient.collection('users').doc(uid).get();
  // }

  // Future<void> _setUserData(User user, String fallbackEmail) {
  //   return _cloudStorageClient.collection('users').doc(user.uid).set(
  //         LocalUserModel(
  //           uid: user.uid,
  //           email: user.email ?? fallbackEmail,
  //           points: 0,
  //           fullName: user.displayName ?? '',
  //           profilePic: user.photoURL ?? '',
  //         ).toMap(),
  //       );
  // }

  // Future<void> _updateUserData(DataMap dataMap) async {
  //   await _cloudStorageClient
  //       .collection('users')
  //       .doc(_authClient.currentUser?.uid)
  //       .update(dataMap);
  // }
}
