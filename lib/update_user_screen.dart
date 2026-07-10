import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UpdateUser extends StatefulWidget {
  final Map<String, dynamic> user;
  const UpdateUser({super.key, required this.user});

  @override
  State<UpdateUser> createState() => _UpdateUserState();
}

class _UpdateUserState extends State<UpdateUser> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final dbReference = FirebaseFirestore.instance.collection("users");

  @override
  void initState() {
    super.initState();
    name.text = widget.user["name"];
    email.text = widget.user["email"];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.lime,
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              TextFormField(
                controller: name,
                decoration: InputDecoration(label: Text("Name")),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: email,
                decoration: InputDecoration(label: Text("Email")),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  // FIXED: Changed keys to String literals "name" and "email"
                  await dbReference.doc(widget.user["id"]).update({
                    "name": name.text,
                    "email": email.text,
                  });
                  Navigator.pop(context);
                },
                child: Text("Update User"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
