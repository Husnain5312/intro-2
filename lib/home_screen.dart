import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_intro/add_user.dart';
import 'package:firebase_intro/auth/veiws/login.dart';
import 'package:firebase_intro/update_user_screen.dart'; // Make sure this contains class UpdateUser
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final dbRef = FirebaseFirestore.instance.collection("users");
  List<Map<String, dynamic>> users = [];

  void fetchDate() async {
    dbRef.snapshots().listen((data) {
      setState(() {
        users.clear();
        for (var doc in data.docs) {
          // Convert the document data to a mutable map
          Map<String, dynamic> userData = Map<String, dynamic>.from(doc.data());

          // FIXED: Explicitly inject the document ID into the map
          userData["id"] = doc.id;

          users.add(userData);
        }
      });
    });
  }

  @override
  void initState() {
    fetchDate();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Database", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text("Logout"),
                      content: Text("Are you sure to logout"),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Cancel"),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Login()),
                            );
                          },
                          child: Text("Logout",style: TextStyle(color: Colors.red),),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Icon(Icons.logout, color: Colors.white),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          for (var user in users)
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UpdateUser(user: user),
                  ),
                );
              },
              title: Text(user["name"] ?? "No Name"),
              subtitle: Text(user["email"] ?? "No Email"),
              trailing: IconButton(
                onPressed: () async {
                  // This will now work perfectly because user["id"] is no longer null
                  await dbRef.doc(user["id"]).delete();
                },
                icon: Icon(Icons.delete),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddUser()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
