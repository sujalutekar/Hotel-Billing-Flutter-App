// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hotel_billing/core/provider/current_usermodel.dart';
import 'package:hotel_billing/features/auth/model/user_model.dart';
import 'package:provider/provider.dart';

class AuthRepositories {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  //function to check if the hotel id exists
  Future<bool> hotelExist(String hotelId) async {
    bool exists = false;

    try {
      DocumentSnapshot doc = await _firebaseFirestore
          .collection('hotels')
          .doc(hotelId)
          .get();
      exists = doc.exists;
    } catch (e) {
      log('Error checking hotel ID existence: $e');
    }

    return exists;
  }

  Future<bool> registerWithEmailAndPassword({
    required BuildContext context,
    required String name,
    required String email,
    required String password,
    required String hotelId,
  }) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final UserModel user = UserModel(
        id: userCredential.user!.uid,
        name: name,
        email: email,
        isAdmin: false,
        hotelId: hotelId,
      );

      // Add user to hotel branch
      await _firebaseFirestore
          .collection('hotels')
          .doc(hotelId)
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(user.toMap());

      // Store user data globally
      await _firebaseFirestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(user.toMap());

      context.read<CurrentUsermodel>().setUserModel(user);

      return true;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

  Future<UserModel> loginWithEmailAndPassword({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    UserModel userModel = UserModel(
      id: '',
      name: '',
      email: '',
      isAdmin: false,
      hotelId: '',
    );

    try {
      await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password)
          .then((value) async {
            await _firebaseFirestore
                .collection('users')
                .doc(value.user!.uid)
                .get()
                .then((user) {
                  userModel = UserModel.fromMap(user.data()!);

                  context.read<CurrentUsermodel>().setUserModel(
                    UserModel.fromMap(user.data()!),
                  );
                });
          });
    } on FirebaseAuthException catch (e) {
      log(e.message.toString());
    }

    return userModel;
  }

  //get user data function
  Future<UserModel> getUserData() async {
    User? currentUser = _firebaseAuth.currentUser;

    if (currentUser == null) {
      throw Exception('No user is currently signed in.');
    }

    DocumentSnapshot userDoc = await _firebaseFirestore
        .collection('users')
        .doc(currentUser.uid)
        .get();

    if (!userDoc.exists) {
      throw Exception('User data not found.');
    }

    return UserModel.fromMap(userDoc.data() as Map<String, dynamic>);
  }
}
