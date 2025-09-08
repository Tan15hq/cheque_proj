import 'package:firebase_auth/firebase_auth.dart';
//import 'package:firebase_firestore/firebase_firestore.dart'; // Import Firestore
import 'package:flutter/material.dart';
import '../lib1/main.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../lib1/home.dart';

class OtpPage extends StatefulWidget {
  @override
  _OtpPageState createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  FirebaseAuth auth = FirebaseAuth.instance;
  TextEditingController codeController = TextEditingController();

  Future<void> checkAndSaveUser(String uid) async {
    final userExists = await doesUserExist(uid);
    if (!userExists) {
      // Prompt the user for their name
      await showDialog(
        context: context,
        builder: (context) {
          String name = ''; // Initialize with an empty string
          return AlertDialog(
            title: Text('Enter Your Name'),
            content: TextField(
              onChanged: (value) {
                name = value;
              },
            ),
            actions: [
              ElevatedButton(
                onPressed: () async {
                  // Save the name to Firestore
                  await saveUserName(uid, name);
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: Text('Save'),
              ),
            ],
          );
        },
      );
    }
  }

  Future<bool> doesUserExist(String uid) async {
    final userDoc =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();
    return userDoc.exists;
  }

  Future<void> saveUserName(String uid, String name) async {
    await FirebaseFirestore.instance.collection('users').doc(uid).set({
      'name': name,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('OTP Verification'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 50),
              child: Image.network(
                'https://i.pinimg.com/736x/40/78/f9/4078f9f1cb24f4020bed0062957a54ff.jpg',
                height: 200,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
              child: TextField(
                controller: codeController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter OTP',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  primary: Colors.green,
                ),
                onPressed: () async {
                  try {
                    PhoneAuthCredential credential =
                        PhoneAuthProvider.credential(
                      verificationId: MyHomePage.verifyId,
                      smsCode: codeController.text.toString(),
                    );
                    await auth.signInWithCredential(credential);

                    // Check and save user data
                    final uid = auth.currentUser!.uid;
                    await checkAndSaveUser(uid);

                    // Navigate to the home screen (replace with your actual home screen)
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePage(),
                      ),
                    );
                  } catch (e) {
                    // Handle error here
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Wrong OTP")),
                    );
                  }
                },
                child: const Text("CONFIRM"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
