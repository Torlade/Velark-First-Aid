import 'package:flutter/material.dart';

class DisclaimerPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFffffff), // Set the background color
      appBar: AppBar(
        backgroundColor: Color(0xFF00BF63),
        elevation: 0,
        title: Text(
          'Disclaimer',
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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDisclaimerContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDisclaimerContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 2.0),
        Text(
          'Legal Disclaimer',
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 10.0),
        Text(
          'This medical app is intended for informational purposes only. It is not a substitute for professional medical advice, diagnosis, or treatment. The content provided in this app is based on best practices and current medical knowledge but may not account for every possible medical condition or treatment option',
          style: TextStyle(
            fontSize: 16.0,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 20.0),
        Text(
          'Liability Disclaimer',
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 10.0),
        Text(
          'The developer of this app assume no responsibility or liability for any injury, loss, or damage incurred as a direct or indirect result of the use or misuse of this app. By using this app, the user acknowledges that first aid measures provided here are basic guidance and should not be used as a replacement for emergency medical services or professional consultation. Always seek the advice of a qualified healthcare provider with any questions regarding a medical condition',
          style: TextStyle(
            fontSize: 16.0,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 20.0),
        Text(
          'No Warranties',
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 10.0),
        Text(
          'This app is provided on an "as is" basis without any warranties of any kind, either expressed or implied. The developer does not warrant that the app will be available at all times, or that the information in the app will be accurate, complete, or current.',
          style: TextStyle(
            fontSize: 16.0,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 20.0),
        Text(
          'Professional Medical Advice',
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 10.0),
        Text(
          'This app does not constitute professional medical advice. All medical content provided is meant for educational and informational purposes only. Always consult your doctor or healthcare provider for professional advice in any medical emergency.',
          style: TextStyle(
            fontSize: 16.0,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 20.0),
        Text(
          'Limitation of Liability',
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 10.0),
        Text(
          'Under no circumstances shall the developer be held liable for any direct, indirect, incidental, special, or consequential damages arising from the use of this app. This includes, but is not limited to, harm resulting from incorrect medical information, misinterpretation of the content, or delays in obtaining proper medical attention.',
          style: TextStyle(
            fontSize: 16.0,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 20.0),
        Text(
          'Changes to Disclaimer',
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 10.0),
        Text(
          'Velark reserves the right to make changes to this disclaimer at any time. Users are encouraged to review this disclaimer periodically to stay informed of updates.',
          style: TextStyle(
            fontSize: 16.0,
            color: Colors.black,
            fontFamily: 'Manrope',
          ),
        ),
        const SizedBox(height: 20.0),
      ],
    );
  }
}
