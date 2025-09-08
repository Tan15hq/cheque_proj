import 'package:flutter/material.dart';
import 'package:cheque_app/provider/auth_provider.dart';
import 'package:cheque_app/screens/welcome_screen.dart';
import 'package:provider/provider.dart';
import 'package:cheque_app/screens/profile_screen.dart';
import 'package:cheque_app/screens/banks_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final ap = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text("CheQuic"),
        actions: [
          PopupMenuButton(
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(
                  child: ListTile(
                    title: Text('Profile'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProfileScreen(),
                        ),
                      );
                    },
                  ),
                ),
                PopupMenuItem(
                  child: ListTile(
                    title: Text('Logout'),
                    onTap: () {
                      ap.userSignOut().then((value) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const WelcomeScreen(),
                          ),
                        );
                      });
                    },
                  ),
                ),
              ];
            },
          ),
        ],
      ),
      body: Container(
        color: const Color.fromARGB(
            255, 239, 227, 241), // Set your desired background color here
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 0), // Add top padding
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white, // White container background color
                    borderRadius:
                        BorderRadius.circular(10), // Add border radius
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(16),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BanksScreen(),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        Icon(
                          Icons
                              .account_balance, // Replace with your desired icon
                          size: 60, // Adjust the icon size as needed
                          color:
                              Colors.purple, // Adjust the icon color as needed
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Add/View Bank Accounts',
                          style: TextStyle(
                            color: Colors.black, // Text color
                            fontSize: 18, // Text size
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment(0.0,
                    0.7), // Adjust the alignment to place it in the middle to bottom
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white, // White container background color
                    borderRadius:
                        BorderRadius.circular(10), // Add border radius
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(16),
                  child: InkWell(
                    onTap: () {
                      // Add logic to scan cheques here
                    },
                    child: Column(
                      children: [
                        Icon(
                          Icons.camera, // Replace with your desired icon
                          size: 60, // Adjust the icon size as needed
                          color:
                              Colors.black, // Adjust the icon color as needed
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Scan Cheque',
                          style: TextStyle(
                            color: Colors.black, // Text color
                            fontSize: 18, // Text size
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
