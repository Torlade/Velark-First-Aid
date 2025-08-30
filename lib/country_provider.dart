import 'package:flutter/material.dart';

class CountryProvider with ChangeNotifier {
  String _selectedCountry = 'Select Country';
  String _policeContact = '';
  String _ambulanceContact = '';

  String get selectedCountry => _selectedCountry;
  String get policeContact => _policeContact;
  String get ambulanceContact => _ambulanceContact;

  void updateCountry(String country, String police, String ambulance) {
    _selectedCountry = country;
    _policeContact = police;
    _ambulanceContact = ambulance;
    notifyListeners();
  }
}
