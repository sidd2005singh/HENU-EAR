import 'package:flutter/material.dart';
import '../models/user.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  final UserModel user;
  const ProfileScreen({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundColor: AppTheme.sage,
              child: Text(user.name[0], style: TextStyle(fontSize: 48, color: Colors.white)),
            ),
          ),
          SizedBox(height: 20),
          _buildInfoTile('Name', user.name),
          _buildInfoTile('Email', user.email),
          _buildInfoTile('Mobile', user.mobile),
          _buildInfoTile('Address', user.address),
          _buildInfoTile('Earbuds', user.earbudsName ?? 'Not connected'),
          _buildInfoTile('Unique Address', user.uniqueAddress),
          _buildInfoTile('Status', user.isPremium ? 'Premium' : 'Free'),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(label, style: TextStyle(fontSize: 14, color: AppTheme.lightText)),
        subtitle: Text(value, style: TextStyle(fontSize: 16, color: AppTheme.darkText)),
      ),
    );
  }
}