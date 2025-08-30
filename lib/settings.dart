import 'package:flutter/material.dart';

import 'guide.dart';
import 'references.dart';
import 'contact.dart';
import 'disclaimer.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF), // Set the background color
      appBar: AppBar(
        backgroundColor: const Color(0xFF4874E3),
        elevation: 0,
        title: const Text(
          'Settings',
          style: TextStyle(
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Manrope',
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2, // 2 buttons per row
          crossAxisSpacing: 16.0, // Space between columns
          mainAxisSpacing: 16.0, // Space between rows
          children: [
            _buildSettingsButton(context, 'Guide', Icons.book, _navigateToGuide),
            _buildSettingsButton(context, 'References', Icons.list, _navigateToReferences),
            _buildSettingsButton(context, 'Contact', Icons.mail, _navigateToContact),
            _buildSettingsButton(context, 'Disclaimer', Icons.warning, _navigateToDisclaimer),

          ],
        ),
      ),
    );
  }

  // Widget for individual buttons
  Widget _buildSettingsButton(BuildContext context, String label, IconData icon, Function onPressed) {
    return ElevatedButton(
      onPressed: () => onPressed(context), // Call the navigation function
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF00BF63), // Use backgroundColor instead of primary
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0), // Rounded square
        ),
        padding: const EdgeInsets.all(20.0), // Padding inside button
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40.0, color: Colors.white), // Button icon
          const SizedBox(height: 10.0),
          Text(
            label,
            style: const TextStyle(
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Manrope',
            ),
          ),
        ],
      ),
    );
  }

  // Navigation functions (to be implemented later)
  void _navigateToGuide(BuildContext context) {
    // Navigate to Guide page
     Navigator.push(context, MaterialPageRoute(builder: (context) => GuidePage()));
  }

  void _navigateToReferences(BuildContext context) {
    // Navigate to References page
     Navigator.push(context, MaterialPageRoute(builder: (context) => ReferencesPage()));
  }

  void _navigateToContact(BuildContext context) {
    // Navigate to Contact page
    Navigator.push(context, MaterialPageRoute(builder: (context) => ContactPage()));
  }

  void _navigateToDisclaimer(BuildContext context) {
    // Navigate to References page
    Navigator.push(context, MaterialPageRoute(builder: (context) => DisclaimerPage()));
  }
}


