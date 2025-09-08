import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BanksScreen extends StatefulWidget {
  @override
  _BanksScreenState createState() => _BanksScreenState();
}

class _BanksScreenState extends State<BanksScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _accountNumberController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bank Accounts'),
        backgroundColor: Colors.purple,
      ),
      body: Container(
        color: const Color.fromARGB(
            255, 236, 226, 237), // Set your desired background color
        child: Column(
          children: <Widget>[
            Container(
              padding: EdgeInsets.all(16.0),
              color: Colors.white,
              child: Column(
                children: [
                  TextField(
                    controller: _bankNameController,
                    decoration: InputDecoration(
                      labelText: 'Bank Name',
                      labelStyle: TextStyle(color: Colors.purple),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: _accountNumberController,
                    decoration: InputDecoration(
                      labelText: 'Account Number',
                      labelStyle: TextStyle(color: Colors.purple),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _addBankAccount();
                    },
                    child: Text(
                      'Add Bank Account',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      primary: Colors.purple,
                    ),
                  ),
                ],
              ),
            ),
            Divider(),
            Container(
              color: Colors.white,
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    'Your Bank Accounts:',
                    style: TextStyle(
                      color: Colors.purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  _buildBankAccountList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addBankAccount() async {
    final User? user = _auth.currentUser;
    if (user != null) {
      final String uid = user.uid;
      final String bankName = _bankNameController.text;
      final String accountNumber = _accountNumberController.text;

      // Add the bank account to Firestore
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('bankAccounts')
          .add({
        'bankName': bankName,
        'accountNumber': accountNumber,
      }).then((value) {
        // Clear the input fields
        _bankNameController.clear();
        _accountNumberController.clear();
      }).catchError((error) {
        // Handle errors, e.g., show an error message
        print('Error adding bank account: $error');
      });
    }
  }

  Widget _buildBankAccountList() {
    final User? user = _auth.currentUser;
    if (user != null) {
      final String uid = user.uid;
      return StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection('users')
            .doc(uid)
            .collection('bankAccounts')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return CircularProgressIndicator();
          }
          final bankAccounts = snapshot.data!.docs;
          List<Widget> bankAccountWidgets = [];
          for (var bankAccount in bankAccounts) {
            final bankName = bankAccount['bankName'];
            final accountNumber = bankAccount['accountNumber'];
            final bankAccountContainer = Container(
              margin: EdgeInsets.only(bottom: 16.0),
              padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 3,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bank Name: $bankName',
                    style: TextStyle(
                      color: Colors.purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('Account Number: $accountNumber'),
                ],
              ),
            );

            bankAccountWidgets.add(bankAccountContainer);
          }
          return Column(children: bankAccountWidgets);
        },
      );
    } else {
      return Text('User not signed in.');
    }
  }
}
