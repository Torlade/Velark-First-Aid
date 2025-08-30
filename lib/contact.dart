import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFffffff), // Set the background color
      appBar: AppBar(
        backgroundColor: Color(0xFF00BF63),
        elevation: 0,
        title: Text(
          'Contact',
          style: TextStyle(
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Manrope',
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionTitle('Email'),
            buildExample(
              'For general inquiries or suggestions\n\nvelark.contact@gmail.com',
            ),
            SizedBox(height: 16.0),
          ],
        ),
      ),
    );
  }

  // Helper widget for section titles (bold text)
  Widget buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
        fontFamily: 'Manrope',
      ),
    );
  }

  // Helper widget for regular content text
  Widget buildSectionContent(String content) {
    return Text(
      content,
      style: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.normal,
        fontFamily: 'Manrope',
      ),
    );
  }

  // Helper widget for example or additional tips (italic text or smaller font)
  Widget buildExample(String example) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Text(
        example,
        style: TextStyle(
          fontSize: 16.0,
          fontFamily: 'Manrope',
          color: Colors.grey[800],
        ),
      ),
    );
  }
}
