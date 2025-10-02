import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Profile'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.teal,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
          const SizedBox(height: 20),
          _buildProfileRow("Name", "John Doe"),
          _buildProfileRow("Email", "john@example.com"),
          _buildProfileRow("Phone", "+91 9876543210"),
          _buildProfileRow("Age", "24"),
          _buildProfileRow("Gender", "Male"),
          _buildProfileRow("Height", "178 cm"),
          _buildProfileRow("Weight", "72 kg"),
          const SizedBox(height: 30),
          ListTile(
            leading: const Icon(Icons.group_add),
            title: const Text("Add Family Members"),
            onTap: () {
              // TODO: Navigate to Add Family Page
            },
          ),
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text("Edit Personal Info"),
            onTap: () {
              // TODO: Navigate to Edit Profile Page
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text("Log Out", style: TextStyle(color: Colors.redAccent)),
            onTap: () {
              // TODO: Implement Logout Logic
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProfileRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          ),
          Expanded(
            flex: 4,
            child: Text(value, style: const TextStyle(fontSize: 16, color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}
