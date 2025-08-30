import 'package:flutter/material.dart';

class GuidePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFffffff), // Set the background color
      appBar: AppBar(
        backgroundColor: Color(0xFF00BF63),
        elevation: 0,
        title: Text(
          'Guide',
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
            buildSectionTitle('Emergency Contacts'),
            buildSectionContent(
              'Contact information for police or ambulance services in different countries may be found in the emergency contacts section, the red button located at the top right of the home screen',
            ),
            SizedBox(height: 16.0),

            buildSectionTitle('1. Overview'),
            buildSectionContent(
              'The "Overview" section gives a brief introduction to the condition or injury. It explains what the condition is, how it typically occurs, and the basic anatomy or causes involved. This section is useful for understanding the broader context of the injury or illness\n\nIt is not necessary to read, so in an emergency setting one may skip this section',
            ),

            SizedBox(height: 16.0),
            buildSectionTitle('2. Signs and Symptoms'),
            buildSectionContent(
              'This section lists the most common signs and symptoms that may indicate the injury or medical condition. This helps users identify whether a person might be suffering from the issue based on visible or physical signs\n\nSigns and symptoms may differ depending on the person',
            ),

            SizedBox(height: 16.0),
            buildSectionTitle('3. First Aid Steps'),
            buildSectionContent(
              'This section provides step-by-step instructions for administering first aid. These steps are numbered and accompanied by clear language to guide the user through immediate care\n\nSteps may be accompanied by pictures or slideshows to demonstrate the procedure',
            ),

            SizedBox(height: 16.0),
            buildSectionTitle('4. Do Not'),
            buildSectionContent(
              'This section outlines critical warnings and common mistakes to avoid while administering first aid. It helps prevent well-intentioned actions that might worsen the situation\n\nIt is important to read this section, do not skip any information',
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
          fontSize: 15.0,
          fontStyle: FontStyle.italic,
          fontFamily: 'Manrope',
          color: Colors.grey[700],
        ),
      ),
    );
  }
}
