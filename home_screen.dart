import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'editor_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(
        title: Text('VideoEditAI'),
        actions: [
          IconButton(onPressed: () async { await FirebaseAuth.instance.signOut(); }, icon: Icon(Icons.logout))
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (user != null) ...[
              CircleAvatar(child: Text(user.displayName?.substring(0,1) ?? 'U')),
              SizedBox(height:8),
              Text(user.displayName ?? user.phoneNumber ?? user.email ?? 'User'),
            ],
            SizedBox(height:20),
            ElevatedButton.icon(
              icon: Icon(Icons.video_library),
              label: Text('Pick / Edit Video'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditorScreen())),
            )
          ],
        ),
      ),
    );
  }
}
