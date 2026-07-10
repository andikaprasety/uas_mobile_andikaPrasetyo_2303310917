import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const CircleAvatar(
              radius: 60,
              child: Icon(
                Icons.person,
                size: 70,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              margin: const EdgeInsets.all(15),
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Nama"),
                subtitle: const Text("Andika Prasetyo"),
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              child: ListTile(
                leading: const Icon(Icons.badge),
                title: const Text("NIM"),
                subtitle: const Text("2303310920"),
              ),
            ),
            Card(
              margin: const EdgeInsets.all(15),
              child: ListTile(
                leading: const Icon(Icons.school),
                title: const Text("Program Studi"),
                subtitle: const Text("S1 Informatika"),
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              child: ListTile(
                leading: const Icon(Icons.account_balance),
                title: const Text("Universitas"),
                subtitle: const Text("Universitas Satya Terra Bhinneka"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
