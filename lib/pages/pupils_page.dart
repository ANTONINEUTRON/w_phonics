import 'package:flutter/material.dart';

class PupilsPage extends StatelessWidget {
  // Mock data for student profiles
  final List<Map<String, dynamic>> mockPupils = [
    {'name': 'Yewy Okusanya', 'color': Colors.red.shade400, 'initial': 'Y'},
    {'name': 'Uche Chi', 'color': Colors.blue.shade400, 'initial': 'U'},
    {'name': 'Hauwa Jib', 'color': Colors.green.shade400, 'initial': 'H'},
    {'name': 'Cyn Thia', 'color': Colors.orange.shade400, 'initial': 'C'},
  ];

  const PupilsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pupil Profiles',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo.shade800,
        elevation: 4,
      ),

      // List of Pupil Cards replaces the placeholder text
      body: ListView.builder(
        itemCount: mockPupils.length,
        itemBuilder: (context, index) {
          return PupilCard(pupil: mockPupils[index]);
        },
        padding: const EdgeInsets.all(16.0),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Add New Pupil tapped!');
        },
        backgroundColor: Colors.pinkAccent,
        child: const Icon(Icons.person_add, color: Colors.white),
      ),
    );
  }
}

// Custom Widget to display each pupil's profile card
class PupilCard extends StatelessWidget {
  final Map<String, dynamic> pupil;

  const PupilCard({super.key, required this.pupil});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: ListTile(
          // Set a vertical padding to make the card large and easy to tap
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),

          // LEFT SIDE: Initial/Profile Placeholder
          leading: CircleAvatar(
            radius: 30, // Large avatar size
            backgroundColor: pupil['color'], // Use the bright color defined in the mock data
            child: Text(
              pupil['initial'],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),

          // MIDDLE: Student Name (Large Font)
          title: Text(
            pupil['name'],
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          // RIGHT SIDE: Arrow to view details
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 20,
            color: Colors.grey.shade600,
          ),

          // Make it tappable!
          onTap: () {
            print('Tapped to view profile for ${pupil['name']}');
          },
        ),
      ),
    );
  }
}
}
