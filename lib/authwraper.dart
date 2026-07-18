import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_intro/admin/admin_home.dart';
import 'package:firebase_intro/admin/seller_home.dart';
import 'package:firebase_intro/admin/user_home.dart';
import 'package:firebase_intro/auth/veiws/login.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Text('Something went wrong: ${snapshot.error}'),
            ),
          );
        }

        if (!snapshot.hasData || snapshot.data == null) {
          return Login();
        }

        final currentUserId = snapshot.data!.uid;

        return FutureBuilder<DocumentSnapshot>(
          future: FirebaseFirestore.instance
              .collection("users")
              .doc(currentUserId)
              .get(),
          builder: (context, userSnapshot) {
            if (userSnapshot.connectionState == ConnectionState.waiting) {
              return Scaffold(body: Center(child: CircularProgressIndicator()));
            }

            if (userSnapshot.hasError ||
                !userSnapshot.hasData ||
                !userSnapshot.data!.exists) {
              return Login();
            }

            final data = userSnapshot.data!.data() as Map<String, dynamic>?;
            final role = data?['role'] ?? 'user';

            if (role == "admin") {
              return AdminHome();
            } else if (role == "seller") {
              return SellerHome();
            } else if (role == "user") {
              return UserHome();
            } else {
              return Login();
            }
          },
        );
      },
    );
  }
}
