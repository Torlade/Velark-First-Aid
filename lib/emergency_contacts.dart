import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'country_provider.dart';

class EmergencyContactsPage extends StatefulWidget {
  @override
  _EmergencyContactsPageState createState() => _EmergencyContactsPageState();
}

class _EmergencyContactsPageState extends State<EmergencyContactsPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final List<Map<String, String>> countries = [
    {'name': 'Afghanistan', 'flag': '🇦🇫', 'police': '119', 'ambulance': '112'},
    {'name': 'Albania', 'flag': '🇦🇱', 'police': '112 / 129', 'ambulance': '127'},
    {'name': 'Algeria', 'flag': '🇩🇿', 'police': '1548', 'ambulance': '14'},
    {'name': 'Andorra', 'flag': '🇦🇩', 'police': '110', 'ambulance': '116'},
    {'name': 'Angola', 'flag': '🇦🇴', 'police': '113', 'ambulance': '112 / 116'},
    {'name': 'Antigua and Barbuda', 'flag': '🇦🇬', 'police': '911 / 999', 'ambulance': '911'},
    {'name': 'Argentina', 'flag': '🇦🇷', 'police': '911', 'ambulance': '107'},
    {'name': 'Armenia', 'flag': '🇦🇲', 'police': '102 / 911', 'ambulance': '103'},
    {'name': 'Australia', 'flag': '🇦🇺', 'police': '000', 'ambulance': '000'},
    {'name': 'Austria', 'flag': '🇦🇹', 'police': '112 / 133', 'ambulance': '144'},
    {'name': 'Azerbaijan', 'flag': '🇦🇿', 'police': '112 / 102', 'ambulance': '112'},
    {'name': 'Bahamas', 'flag': '🇧🇸', 'police': '911 / 919', 'ambulance': '911'},
    {'name': 'Bahrain', 'flag': '🇧🇭', 'police': '999 / 112', 'ambulance': '999'},
    {'name': 'Bangladesh', 'flag': '🇧🇩', 'police': '999', 'ambulance': '999'},
    {'name': 'Barbados', 'flag': '🇧🇧', 'police': '211', 'ambulance': '511'},
    {'name': 'Belarus', 'flag': '🇧🇾', 'police': '102', 'ambulance': '103'},
    {'name': 'Belgium', 'flag': '🇧🇪', 'police': '112 / 101', 'ambulance': '112'},
    {'name': 'Belize', 'flag': '🇧🇿', 'police': '911', 'ambulance': '911'},
    {'name': 'Benin', 'flag': '🇧🇯', 'police': '117', 'ambulance': '112'},
    {'name': 'Bhutan', 'flag': '🇧🇹', 'police': '113', 'ambulance': '112'},
    {'name': 'Bolivia', 'flag': '🇧🇴', 'police': '911 / 110', 'ambulance': '911 / 118'},
    {'name': 'Bosnia and Herzegovina', 'flag': '🇧🇦', 'police': '122', 'ambulance': '124'},
    {'name': 'Botswana', 'flag': '🇧🇼', 'police': '999', 'ambulance': '997'},
    {'name': 'Brazil', 'flag': '🇧🇷', 'police': '190', 'ambulance': '192'},
    {'name': 'Brunei', 'flag': '🇧🇳', 'police': '993', 'ambulance': '991'},
    {'name': 'Bulgaria', 'flag': '🇧🇬', 'police': '112', 'ambulance': '112 / 150'},
    {'name': 'Burkina Faso', 'flag': '🇧🇫', 'police': '17', 'ambulance': '112'},
    {'name': 'Burundi', 'flag': '🇧🇮', 'police': '117', 'ambulance': '112'},
    {'name': 'Cambodia', 'flag': '🇰🇭', 'police': '117', 'ambulance': '119'},
    {'name': 'Cameroon', 'flag': '🇨🇲', 'police': '117', 'ambulance': '112'},
    {'name': 'Canada', 'flag': '🇨🇦', 'police': '911', 'ambulance': '911'},
    {'name': 'Cape Verde', 'flag': '🇨🇻', 'police': '132', 'ambulance': '130'},
    {'name': 'Central African Republic', 'flag': '🇨🇫', 'police': '117', 'ambulance': '1220'},
    {'name': 'Chad', 'flag': '🇹🇩', 'police': '17', 'ambulance': '2251'},
    {'name': 'Chile', 'flag': '🇨🇱', 'police': '133', 'ambulance': '131'},
    {'name': 'China', 'flag': '🇨🇳', 'police': '110', 'ambulance': '120'},
    {'name': 'Colombia', 'flag': '🇨🇴', 'police': '123', 'ambulance': '125'},
    {'name': 'Comoros', 'flag': '🇰🇲', 'police': '17', 'ambulance': '772-03-73'},
    {'name': 'Congo', 'flag': '🇨🇬', 'police': '117', 'ambulance': '119'},
    {'name': 'Costa Rica', 'flag': '🇨🇷', 'police': '911 / 112', 'ambulance': '911'},
    {'name': 'Croatia', 'flag': '🇭🇷', 'police': '112 / 192', 'ambulance': '112 / 194'},
    {'name': 'Cuba', 'flag': '🇨🇺', 'police': '106', 'ambulance': '104'},
    {'name': 'Cyprus', 'flag': '🇨🇾', 'police': '112 / 199', 'ambulance': '112 / 199'},
    {'name': 'Czech Republic', 'flag': '🇨🇿', 'police': '112 / 158', 'ambulance': '112 / 155'},
    {'name': 'Denmark', 'flag': '🇩🇰', 'police': '112', 'ambulance': '112'},
    {'name': 'Djibouti', 'flag': '🇩🇯', 'police': '17', 'ambulance': '19'},
    {'name': 'Dominica', 'flag': '🇩🇲', 'police': '999', 'ambulance': '999'},
    {'name': 'Dominican Republic', 'flag': '🇩🇴', 'police': '911', 'ambulance': '911'},
    {'name': 'Ecuador', 'flag': '🇪🇨', 'police': '911 / 101', 'ambulance': '911 / 131'},
    {'name': 'Egypt', 'flag': '🇪🇬', 'police': '122 / 112', 'ambulance': '123'},
    {'name': 'El Salvador', 'flag': '🇸🇻', 'police': '911', 'ambulance': '911 / 132'},
    {'name': 'Equatorial Guinea', 'flag': '🇬🇶', 'police': '114', 'ambulance': '115'},
    {'name': 'Eritrea', 'flag': '🇪🇷', 'police': '113', 'ambulance': '114'},
    {'name': 'Estonia', 'flag': '🇪🇪', 'police': '112', 'ambulance': '112'},
    {'name': 'Eswatini', 'flag': '🇸🇿', 'police': '999', 'ambulance': '977'},
    {'name': 'Ethiopia', 'flag': '🇪🇹', 'police': '911', 'ambulance': '911'},
    {'name': 'Fiji', 'flag': '🇫🇯', 'police': '911 / 917', 'ambulance': '911'},
    {'name': 'Finland', 'flag': '🇫🇮', 'police': '112', 'ambulance': '112'},
    {'name': 'France', 'flag': '🇫🇷', 'police': '112 / 17', 'ambulance': '112 / 15'},
    {'name': 'Gabon', 'flag': '🇬🇦', 'police': '1730', 'ambulance': '1300'},
    {'name': 'Gambia', 'flag': '🇬🇲', 'police': '117', 'ambulance': '116'},
    {'name': 'Georgia', 'flag': '🇬🇪', 'police': '110 / 112', 'ambulance': '112'},
    {'name': 'Germany', 'flag': '🇩🇪', 'police': '110', 'ambulance': '112'},
    {'name': 'Ghana', 'flag': '🇬🇭', 'police': '112', 'ambulance': '193'},
    {'name': 'Greece', 'flag': '🇬🇷', 'police': '100 / 112', 'ambulance': '166'},
    {'name': 'Grenada', 'flag': '🇬🇩', 'police': '911', 'ambulance': '911'},
    {'name': 'Guatemala', 'flag': '🇬🇹', 'police': '110', 'ambulance': '120'},
    {'name': 'Guinea', 'flag': '🇬🇳', 'police': '117', 'ambulance': '18'},
    {'name': 'Guinea-Bissau', 'flag': '🇬🇼', 'police': '112', 'ambulance': '119'},
    {'name': 'Guyana', 'flag': '🇬🇾', 'police': '911', 'ambulance': '913'},
    {'name': 'Haiti', 'flag': '🇭🇹', 'police': '114', 'ambulance': '116'},
    {'name': 'Honduras', 'flag': '🇭🇳', 'police': '911', 'ambulance': '195'},
    {'name': 'Hungary', 'flag': '🇭🇺', 'police': '112 / 107', 'ambulance': '112 / 104'},
    {'name': 'Iceland', 'flag': '🇮🇸', 'police': '112', 'ambulance': '112'},
    {'name': 'India', 'flag': '🇮🇳', 'police': '100', 'ambulance': '112'},
    {'name': 'Indonesia', 'flag': '🇮🇩', 'police': '112 / 110', 'ambulance': '118 / 119'},
    {'name': 'Iran', 'flag': '🇮🇷', 'police': '110', 'ambulance': '115'},
    {'name': 'Iraq', 'flag': '🇮🇶', 'police': '112 / 911', 'ambulance': '122'},
    {'name': 'Ireland', 'flag': '🇮🇪', 'police': '112', 'ambulance': '112'},
    {'name': 'Israel', 'flag': '🇮🇱', 'police': '100', 'ambulance': '101'},
    {'name': 'Italy', 'flag': '🇮🇹', 'police': '112', 'ambulance': '112'},
    {'name': 'Jamaica', 'flag': '🇯🇲', 'police': '119', 'ambulance': '110'},
    {'name': 'Japan', 'flag': '🇯🇵', 'police': '110', 'ambulance': '119'},
    {'name': 'Jordan', 'flag': '🇯🇴', 'police': '911 / 112', 'ambulance': '911'},
    {'name': 'Kazakhstan', 'flag': '🇰🇿', 'police': '112', 'ambulance': '103'},
    {'name': 'Kenya', 'flag': '🇰🇪', 'police': '999', 'ambulance': '911'},
    {'name': 'Kiribati', 'flag': '🇰🇮', 'police': '100 / 999', 'ambulance': '194'},
    {'name': 'Kuwait', 'flag': '🇰🇼', 'police': '112', 'ambulance': '112'},
    {'name': 'Kyrgyzstan', 'flag': '🇰🇬', 'police': '112 / 102', 'ambulance': '112 / 103'},
    {'name': 'Laos', 'flag': '🇱🇦', 'police': '191', 'ambulance': '195'},
    {'name': 'Latvia', 'flag': '🇱🇻', 'police': '112 / 110', 'ambulance': '113'},
    {'name': 'Lebanon', 'flag': '🇱🇧', 'police': '999 / 112', 'ambulance': '140'},
    {'name': 'Lesotho', 'flag': '🇱🇸', 'police': '123', 'ambulance': '121'},
    {'name': 'Liberia', 'flag': '🇱🇷', 'police': '911', 'ambulance': '911'},
    {'name': 'Libya', 'flag': '🇱🇾', 'police': '1515', 'ambulance': '193'},
    {'name': 'Liechtenstein', 'flag': '🇱🇮', 'police': '112', 'ambulance': '112 / 144'},
    {'name': 'Lithuania', 'flag': '🇱🇹', 'police': '112', 'ambulance': '112 / 033'},
    {'name': 'Luxembourg', 'flag': '🇱🇺', 'police': '112', 'ambulance': '112'},
    {'name': 'Madagascar', 'flag': '🇲🇬', 'police': '117', 'ambulance': '124'},
    {'name': 'Malawi', 'flag': '🇲🇼', 'police': '997', 'ambulance': '998'},
    {'name': 'Malaysia', 'flag': '🇲🇾', 'police': '999 / 112', 'ambulance': '999'},
    {'name': 'Maldives', 'flag': '🇲🇻', 'police': '119', 'ambulance': '102'},
    {'name': 'Mali', 'flag': '🇲🇱', 'police': '17', 'ambulance': '15 / 112'},
    {'name': 'Malta', 'flag': '🇲🇹', 'police': '112', 'ambulance': '112'},
    {'name': 'Marshall Islands', 'flag': '🇲🇭', 'police': '625 4111', 'ambulance': '625 8666'},
    {'name': 'Mauritania', 'flag': '🇲🇷', 'police': '117', 'ambulance': '101'},
    {'name': 'Mauritius', 'flag': '🇲🇺', 'police': '999 / 112', 'ambulance': '114'},
    {'name': 'Mexico', 'flag': '🇲🇽', 'police': '911', 'ambulance': '065'},
    {'name': 'Micronesia', 'flag': '🇫🇲', 'police': '911', 'ambulance': '911'},
    {'name': 'Moldova', 'flag': '🇲🇩', 'police': '112', 'ambulance': '112'},
    {'name': 'Monaco', 'flag': '🇲🇨', 'police': '17', 'ambulance': '112 / 15'},
    {'name': 'Mongolia', 'flag': '🇲🇳', 'police': '105 / 102', 'ambulance': '103'},
    {'name': 'Montenegro', 'flag': '🇲🇪', 'police': '122 / 112', 'ambulance': '124 / 112'},
    {'name': 'Morocco', 'flag': '🇲🇦', 'police': '19', 'ambulance': '15'},
    {'name': 'Mozambique', 'flag': '🇲🇿', 'police': '119', 'ambulance': '117'},
    {'name': 'Myanmar', 'flag': '🇲🇲', 'police': '999 / 199', 'ambulance': '192'},
    {'name': 'Namibia', 'flag': '🇳🇦', 'police': '10111', 'ambulance': '211111'},
    {'name': 'Nauru', 'flag': '🇳🇷', 'police': '110', 'ambulance': '111'},
    {'name': 'Nepal', 'flag': '🇳🇵', 'police': '100', 'ambulance': '102'},
    {'name': 'Netherlands', 'flag': '🇳🇱', 'police': '112', 'ambulance': '112'},
    {'name': 'New Zealand', 'flag': '🇳🇿', 'police': '111 / 112', 'ambulance': '111'},
    {'name': 'Nicaragua', 'flag': '🇳🇮', 'police': '118', 'ambulance': '128'},
    {'name': 'Niger', 'flag': '🇳🇪', 'police': '17', 'ambulance': '15'},
    {'name': 'Nigeria', 'flag': '🇳🇬', 'police': '112', 'ambulance': '112'},
    {'name': 'North Korea', 'flag': '🇰🇵', 'police': '112', 'ambulance': '119'},
    {'name': 'North Macedonia', 'flag': '🇲🇰', 'police': '192 / 112', 'ambulance': '194 / 112'},
    {'name': 'Norway', 'flag': '🇳🇴', 'police': '112', 'ambulance': '113'},
    {'name': 'Oman', 'flag': '🇴🇲', 'police': '9999 / 112', 'ambulance': '9999'},
    {'name': 'Pakistan', 'flag': '🇵🇰', 'police': '15', 'ambulance': '115 / 1122'},
    {'name': 'Palau', 'flag': '🇵🇼', 'police': '911', 'ambulance': '911'},
    {'name': 'Palestine', 'flag': '🇵🇸', 'police': '100', 'ambulance': '101'},
    {'name': 'Panama', 'flag': '🇵🇦', 'police': '104', 'ambulance': '911'},
    {'name': 'Papua New Guinea', 'flag': '🇵🇬', 'police': '112 / 000', 'ambulance': '111'},
    {'name': 'Paraguay', 'flag': '🇵🇾', 'police': '911', 'ambulance': '911'},
    {'name': 'Peru', 'flag': '🇵🇪', 'police': '911 / 105', 'ambulance': '106'},
    {'name': 'Philippines', 'flag': '🇵🇭', 'police': '911', 'ambulance': '911'},
    {'name': 'Poland', 'flag': '🇵🇱', 'police': '112', 'ambulance': '999 / 112'},
    {'name': 'Portugal', 'flag': '🇵🇹', 'police': '112', 'ambulance': '112'},
    {'name': 'Qatar', 'flag': '🇶🇦', 'police': '999', 'ambulance': '999'},
    {'name': 'Romania', 'flag': '🇷🇴', 'police': '112', 'ambulance': '112'},
    {'name': 'Russia', 'flag': '🇷🇺', 'police': '102 / 112', 'ambulance': '103 / 112'},
    {'name': 'Rwanda', 'flag': '🇷🇼', 'police': '112', 'ambulance': '912'},
    {'name': 'Saint Kitts and Nevis', 'flag': '🇰🇳', 'police': '911', 'ambulance': '911'},
    {'name': 'Saint Lucia', 'flag': '🇱🇨', 'police': '999', 'ambulance': '911'},
    {'name': 'Saint Vincent and the Grenadines', 'flag': '🇻🇨', 'police': '911', 'ambulance': '999'},
    {'name': 'Samoa', 'flag': '🇼🇸', 'police': '999', 'ambulance': '996'},
    {'name': 'San Marino', 'flag': '🇸🇲', 'police': '112 / 113', 'ambulance': '118'},
    {'name': 'Sao Tome and Principe', 'flag': '🇸🇹', 'police': '112', 'ambulance': '112'},
    {'name': 'Saudi Arabia', 'flag': '🇸🇦', 'police': '999', 'ambulance': '997'},
    {'name': 'Senegal', 'flag': '🇸🇳', 'police': '17', 'ambulance': '18'},
    {'name': 'Serbia', 'flag': '🇷🇸', 'police': '192 / 112', 'ambulance': '194'},
    {'name': 'Seychelles', 'flag': '🇸🇨', 'police': '999 / 112', 'ambulance': '999'},
    {'name': 'Sierra Leone', 'flag': '🇸🇱', 'police': '019', 'ambulance': '999'},
    {'name': 'Singapore', 'flag': '🇸🇬', 'police': '999', 'ambulance': '995'},
    {'name': 'Slovakia', 'flag': '🇸🇰', 'police': '158', 'ambulance': '155'},
    {'name': 'Slovenia', 'flag': '🇸🇮', 'police': '113 / 112', 'ambulance': '112'},
    {'name': 'Solomon Islands', 'flag': '🇸🇧', 'police': '911 / 999', 'ambulance': '911'},
    {'name': 'Somalia', 'flag': '🇸🇴', 'police': '888', 'ambulance': '999'},
    {'name': 'South Africa', 'flag': '🇿🇦', 'police': '112 / 10111', 'ambulance': '10177'},
    {'name': 'South Korea', 'flag': '🇰🇷', 'police': '112', 'ambulance': '119'},
    {'name': 'South Sudan', 'flag': '🇸🇸', 'police': '777', 'ambulance': '999'},
    {'name': 'Spain', 'flag': '🇪🇸', 'police': '112 / 091', 'ambulance': '112 / 061'},
    {'name': 'Sri Lanka', 'flag': '🇱🇰', 'police': '119', 'ambulance': '110'},
    {'name': 'Sudan', 'flag': '🇸🇩', 'police': '999', 'ambulance': '999'},
    {'name': 'Suriname', 'flag': '🇸🇷', 'police': '115', 'ambulance': '113'},
    {'name': 'Sweden', 'flag': '🇸🇪', 'police': '112', 'ambulance': '112'},
    {'name': 'Switzerland', 'flag': '🇨🇭', 'police': '117 / 112', 'ambulance': '144'},
    {'name': 'Syria', 'flag': '🇸🇾', 'police': '112', 'ambulance': '110'},
    {'name': 'Taiwan', 'flag': '🇹🇼', 'police': '110', 'ambulance': '119'},
    {'name': 'Tajikistan', 'flag': '🇹🇯', 'police': '112 / 102', 'ambulance': '103'},
    {'name': 'Tanzania', 'flag': '🇹🇿', 'police': '999 / 112', 'ambulance': '114'},
    {'name': 'Thailand', 'flag': '🇹🇭', 'police': '191', 'ambulance': '191'},
    {'name': 'Timor-Leste', 'flag': '🇹🇱', 'police': '112', 'ambulance': '112'},
    {'name': 'Togo', 'flag': '🇹🇬', 'police': '117', 'ambulance': '8200'},
    {'name': 'Tonga', 'flag': '🇹🇴', 'police': '911', 'ambulance': '999'},
    {'name': 'Trinidad and Tobago', 'flag': '🇹🇹', 'police': '999', 'ambulance': '811'},
    {'name': 'Tunisia', 'flag': '🇹🇳', 'police': '197', 'ambulance': '190'},
    {'name': 'Turkey', 'flag': '🇹🇷', 'police': '112', 'ambulance': '112'},
    {'name': 'Turkmenistan', 'flag': '🇹🇲', 'police': '102', 'ambulance': '103'},
    {'name': 'Tuvalu', 'flag': '🇹🇻', 'police': '911', 'ambulance': '999'},
    {'name': 'Uganda', 'flag': '🇺🇬', 'police': '112 / 999', 'ambulance': '911'},
    {'name': 'Ukraine', 'flag': '🇺🇦', 'police': '102 / 112', 'ambulance': '103'},
    {'name': 'United Arab Emirates', 'flag': '🇦🇪', 'police': '999', 'ambulance': '998'},
    {'name': 'United Kingdom', 'flag': '🇬🇧', 'police': '999 / 112', 'ambulance': '999'},
    {'name': 'United States of America', 'flag': '🇺🇸', 'police': '911', 'ambulance': '911'},
    {'name': 'Uruguay', 'flag': '🇺🇾', 'police': '911', 'ambulance': '105'},
    {'name': 'Uzbekistan', 'flag': '🇺🇿', 'police': '112 / 102', 'ambulance': '101'},
    {'name': 'Vanuatu', 'flag': '🇻🇺', 'police': '111', 'ambulance': '112'},
    {'name': 'Vatican City', 'flag': '🇻🇦', 'police': '112', 'ambulance': '112'},
    {'name': 'Venezuela', 'flag': '🇻🇪', 'police': '911 / 171', 'ambulance': '911'},
    {'name': 'Vietnam', 'flag': '🇻🇳', 'police': '113', 'ambulance': '115'},
    {'name': 'Yemen', 'flag': '🇾🇪', 'police': '199', 'ambulance': '191'},
    {'name': 'Zambia', 'flag': '🇿🇲', 'police': '999 / 112', 'ambulance': '992'},
    {'name': 'Zimbabwe', 'flag': '🇿🇼', 'police': '199', 'ambulance': '191'}
    // Add more countries as needed
  ];

  List<Map<String, String>> filteredCountries = [];

  @override
  void initState() {
    super.initState();
    filteredCountries = countries;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      filteredCountries = countries
          .where((country) =>
          country['name']!.toLowerCase().contains(_searchController.text.toLowerCase()))
          .toList();
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      filteredCountries = countries; // Reset filtered list
    });
  }

  void _toggleFocus() {
    if (_focusNode.hasFocus) {
      _focusNode.unfocus();
    } else {
      _focusNode.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final countryProvider = Provider.of<CountryProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Emergency Contacts',
          style: TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xFFFF5757),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.centerRight,
              children: [
                TextField(
                  controller: _searchController,
                  focusNode: _focusNode,
                  onTap: () {
                    _toggleFocus();
                  },
                  decoration: InputDecoration(
                    labelText: 'Search Country',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: _clearSearch,
                    )
                        : null,
                  ),
                ),
                SizedBox(width: 48.0), // Space for clear button
              ],
            ),
            SizedBox(height: 10.0), // Add white space above the container
            Expanded(
              child:
               ListView.builder(
                itemCount: filteredCountries.length,
                itemBuilder: (context, index) {
                  final country = filteredCountries[index];
                  return ListTile(
                    leading: Text(country['flag']!),
                    title: Text(country['name']!),
                    onTap: () {
                      countryProvider.updateCountry(
                        country['name']!,
                        country['police']!,
                        country['ambulance']!,
                      );
                      // Do not pop the context to prevent navigation back
                    },
                  );
                },
              ),
            ),
            if (countryProvider.selectedCountry != 'Select Country') ...[
              SizedBox(height: 15.0), // Add white space above the container
              Container(
                width: 500,
                decoration: BoxDecoration(
                  color: Color(0xFFFF5757), // Set your desired color here
                  borderRadius: BorderRadius.circular(15.0), // Rounded borders
                ),
                padding: const EdgeInsets.all(10.0), // Add padding if needed
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 8.0),
                    Text(
                      ' ${countryProvider.selectedCountry}',
                      style: TextStyle(
                        fontSize: 23.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.white, // Ensure text is readable
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      ' Police: ${countryProvider.policeContact}',
                      style: TextStyle(
                        fontSize: 19.0,
                        color: Colors.white, // Ensure text is readable
                      ),
                    ),
                    Text(
                      ' Ambulance: ${countryProvider.ambulanceContact}',
                      style: TextStyle(
                        fontSize: 19.0,
                        color: Colors.white, // Ensure text is readable
                      ),
                    ),
                  ],
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}