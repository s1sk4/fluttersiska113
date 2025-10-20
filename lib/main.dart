import 'package:flutter/material.dart';

void main() {
  runApp(ProfileApp());
}

class ProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Profile Mahasiswa'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ProfilePage(),
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Foto dan Nama
        Row(
          children: [
            // Pakai Image.network agar bisa troubleshoot
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.network(
                'https://flutter.dev/images/flutter-logo-sharing.png',
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return SizedBox(
                    width: 100,
                    height: 100,
                    child: Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey,
                    child: Icon(Icons.error, color: Colors.red),
                  );
                },
              ),
            ),
            SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Siska Radika',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Software Engineer',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),

        SizedBox(height: 30),

        Row(
          children: [
            Icon(Icons.email, color: Colors.blue),
            SizedBox(width: 10),
            Text('siska113@gmail.com'),
          ],
        ),
        SizedBox(height: 10),

        Row(
          children: [
            Icon(Icons.phone, color: Colors.green),
            SizedBox(width: 10),
            Text('08123456789'),
          ],
        ),
        SizedBox(height: 10),

        Row(
          children: [
            Icon(Icons.location_on, color: Colors.red),
            SizedBox(width: 10),
            Text('Kejapanan Gempol'),
          ],
        ),

        SizedBox(height: 40),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.person_add),
              label: Text('Follow'),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.message),
              label: Text('Message'),
            ),
          ],
        )
      ],
    );
  }
}
