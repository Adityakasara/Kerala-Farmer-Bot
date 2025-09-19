import 'dart:io' show File;

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'farmer_model.dart';
import 'setup_profile_page.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Farmer? _farmer;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  void _loadProfile() {
    final farmerBox = Hive.box<Farmer>('farmers');
    final savedFarmer = farmerBox.get('profile');
    setState(() {
      _farmer = savedFarmer;
    });
  }

  Future<void> _editProfile() async {
    final updated = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SetupProfilePage()),
    );
    if (updated == true) {
      _loadProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Farmer Profile")),
      body: _farmer == null
          ? const Center(child: Text("No profile yet."))
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: _farmer!.avatarPath != null
                        ? Image.file(
                            File(_farmer!.avatarPath!),
                          ).image
                        : const AssetImage("assets/images/default_avatar.png"),
                  ),
                  const SizedBox(height: 20),
                  Text("Name: ${_farmer!.name}"),
                  Text("Village: ${_farmer!.village}"),
                  Text("Phone: ${_farmer!.phone}"),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _editProfile,
                    child: const Text("Edit Profile"),
                  ),
                ],
              ),
            ),
    );
  }
}
