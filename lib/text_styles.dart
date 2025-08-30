// lib/text_styles.dart
import 'package:flutter/material.dart';

class TextStyles {
  static double _titleFontSize = 25.0;
  static double _subtitleFontSize = 21.0;
  static double _aidsubtitleFontSize = 21.0;
  static double _donotsubtitleFontSize = 21.0;
  static double _bodyFontSize = 16.0;

  static TextStyle title(BuildContext context) {
    return TextStyle(
      fontSize: _titleFontSize,
      fontWeight: FontWeight.bold,
      fontFamily: 'Manrope',
    );
  }

  static TextStyle body(BuildContext context) {
    return TextStyle(
      fontSize: _bodyFontSize,
      fontFamily: 'Manrope',
      color: Colors.black,
    );
  }

  static Widget subtitleContainer(BuildContext context, String text) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: const Color(0xFF3BBA2C), // Green background
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: _subtitleFontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontFamily: 'Manrope',
        ),
      ),
    );
  }

  static Widget aidsubtitleContainer(BuildContext context, String text) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFF5D), // Green background
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: _aidsubtitleFontSize,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          fontFamily: 'Manrope',
        ),
      ),
    );
  }
  static Widget donotsubtitleContainer(BuildContext context, String text) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: const Color(0xFFFF5757), // Green background
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: _donotsubtitleFontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontFamily: 'Manrope',
        ),
      ),
    );
  }

  // Optional: To change the font sizes globally from one place
  static void setFontSizes({double? title, double? subtitle, double? body}) {
    if (title != null) _titleFontSize = title;
    if (subtitle != null) _subtitleFontSize = subtitle;
    if (body != null) _bodyFontSize = body;
  }
}
