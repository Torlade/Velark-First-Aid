import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studio_projects/choking_self.dart';
import 'package:studio_projects/dislocation.dart';
import 'package:studio_projects/insect.dart';
import 'package:studio_projects/jellyfish.dart';
import 'package:studio_projects/mouth_bleeding.dart';
import 'package:studio_projects/recovery.dart';
import 'package:studio_projects/tooth.dart';
import 'abdominal_injuries.dart';
import 'alcohol_overdose.dart';
import 'allergic_reaction.dart';
import 'altitude_mountain_sickness.dart';
import 'amputation.dart';
import 'angina.dart';
import 'animal_human_bite.dart';
import 'asthma.dart';
import 'heart_attack.dart';
import 'stroke.dart';
import 'seizure.dart';
import 'settings.dart';
import 'country_provider.dart';
import 'emergency_contacts.dart';
import 'minor_bleeding.dart';
import 'severe_bleeding.dart';
import 'nose_bleed.dart';
import 'closed_bone.dart';
import 'open_bone.dart';
import 'arm_bone.dart';
import 'leg_bone.dart';
import 'minor_burn.dart';
import 'severe_burn.dart';
import 'chest_injury.dart';
import 'adult_cpr.dart';
import 'infant_cpr.dart';
import 'child_cpr.dart';
import 'choking_adult.dart';
import 'choking_infant.dart';
import 'crush_injuries.dart';
import 'hyperglycemia.dart';
import 'hypoglycemia.dart';
import 'drug.dart';
import 'ear_bleeding.dart';
import 'ear_object.dart';
import 'eye_chemical.dart';
import 'eye_imbed.dart';
import 'fainting.dart';
import 'frostbite.dart';
import 'head_injury.dart';
import 'heatstroke.dart';
import 'hypothermia.dart';
import 'neck_spine.dart';
import 'poison_inhale.dart';
import 'poison_swallow.dart';
import 'childbirth.dart';
import 'shock.dart';
import 'snake.dart';
import 'electricalshock.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CountryProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Velark - First Aid',
      debugShowCheckedModeBanner: false,  // removes the DEBUG banner
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Manrope',
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontFamily: 'Manrope'),
          bodyMedium: TextStyle(fontFamily: 'Manrope'),
          displayLarge: TextStyle(fontFamily: 'Manrope'),
          displayMedium: TextStyle(fontFamily: 'Manrope'),
          displaySmall: TextStyle(fontFamily: 'Manrope'),
          headlineMedium: TextStyle(fontFamily: 'Manrope'),
          headlineSmall: TextStyle(fontFamily: 'Manrope'),
          titleLarge: TextStyle(fontFamily: 'Manrope'),
          titleMedium: TextStyle(fontFamily: 'Manrope'),
          titleSmall: TextStyle(fontFamily: 'Manrope'),
          bodySmall: TextStyle(fontFamily: 'Manrope'),
          labelLarge: TextStyle(fontFamily: 'Manrope'),
          labelSmall: TextStyle(fontFamily: 'Manrope'),
        ),
      ),
      home: LoadingScreen(),
    );
  }
}

class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Set background color to pure white
      body: Center(
        child: Image.asset('assets/velarkfull.png'), // Changed to PNG logo
      ),
    );
  }
}

class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MedicalInfoPage(),
    );
  }
}

class MedicalInfoPage extends StatefulWidget {
  @override
  _MedicalInfoPageState createState() => _MedicalInfoPageState();
}

class _MedicalInfoPageState extends State<MedicalInfoPage> {
  TextEditingController _searchController = TextEditingController();
  FocusNode _focusNode = FocusNode();


  List<String> medicalConditions = [
    'Abdominal Injuries',
    'Alcohol Overdose',
    'Allergic Reaction',
    'Altitude / Mountain Sickness',
    'Amputation',
    'Angina',
    'Animal / Human Bite',
    'Asthma Attack',
    'Bleeding',
    'Broken Bone / Fracture',
    'Burns',
    'Chest Injury',
    'Choking',
    'CPR',
    'Crush Injury',
    'Diabetic Emergency',
    'Dislocation',
    'Drug Overdose',
    'Ear Injuries',
    'Electrical Shock',
    'Emergency Childbirth',
    'Eye Injuries',
    'Fainting',
    'Frostbite',
    'Head Injury',
    'Heart Attack',
    'Heat Stroke',
    'Hypothermia',
    'Insect Bite / Sting',
    'Jellyfish Sting',
    'Mouth Injuries',
    'Neck / Spine Injury',
    'Poisoning',
    'Recovery Position',
    'Seizure',
    'Shock',
    'Snake Bite',
    'Stroke',
  ];

  Map<String, List<String>> subtopics = {
    'Bleeding': ['Minor Bleeding', 'Severe Bleeding', 'Nose Bleed'],
    'Broken Bone / Fracture': ['Closed Fracture', 'Open Fracture', 'Arm Fracture', 'Leg Fracture'],
    'Burns': ['Minor Burn', 'Severe Burn'],
    'Choking': ['Adult Choking','Child Choking','Self Choking'],
    'CPR': ['Adult CPR','Child CPR','Infant CPR'],
    'Diabetic Emergency':['High Blood Sugar','Low Blood Sugar'],
    'Ear Injuries':['Bleeding Ear','Object In Ear'],
    'Eye Injuries':['Object In Eye','Chemical In Eye'],
    'Mouth Injuries':['Mouth Bleeding','Knocked Out Tooth'],
    'Poisoning':['Swallowed Poison','Inhaled Poison']
  };

  List<String> filteredConditions = [];
  bool _isBleedingExpanded = false;
  bool _isBrokenBoneExpanded = false;
  bool _isBurnsExpanded = false;
  bool _isChokingExpanded = false;
  bool _isCPRExpanded = false;
  bool _isDiabeticExpanded = false;
  bool _isEarExpanded = false;
  bool _isEyeExpanded = false;
  bool _isMouthExpanded = false;
  bool _isPoisoningExpanded = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    filteredConditions = medicalConditions;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      filteredConditions = medicalConditions.where((condition) {
        if (condition.toLowerCase().contains(_searchController.text.toLowerCase())) {
          return true;
        }
        if (subtopics.containsKey(condition)) {
          return subtopics[condition]!.any((subtopic) =>
              subtopic.toLowerCase().contains(_searchController.text.toLowerCase()));
        }
        return false;
      }).toList();
    });
  }

  void _clearSearch() {
    _searchController.clear();
    _onSearchChanged();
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
    return Scaffold(
      backgroundColor: Color(0xFFffffff),
      appBar: AppBar(
        backgroundColor: Color(0xFFffffff),
        elevation: 0,
        surfaceTintColor: Colors.white,
        title: Stack(
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                padding: EdgeInsets.only(top: 2.0),
                child: Image.asset(
                  'assets/newhomelogo.png', // Path to your Velark logo PNG
                  height: 54.0,
                ),
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 3, horizontal: 5),
                decoration: BoxDecoration(
                  color: Color(0xFFFF5757),
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: IconButton(
                  icon: Icon(Icons.phone, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => EmergencyContactsPage()),
                    );
                  },
                ),
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 3, horizontal: 5),
                decoration: BoxDecoration(
                  color: Color(0xFF4874E3),
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: IconButton(
                  icon: Icon(Icons.settings, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SettingsPage()),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Stack(
              alignment: Alignment.centerRight,
              children: [
                TextField(
                  controller: _searchController,
                  focusNode: _focusNode,
                  onTap: _toggleFocus,
                  decoration: InputDecoration(
                    labelText: 'Search Medical Condition',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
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
          ),
          Expanded(
            child: Scrollbar(
              thumbVisibility: true,
              child: ListView.separated(
                separatorBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Divider(
                    height: 2.0,
                    thickness: 0.8,
                    color: Colors.grey[400],
                  ),
                ),
                itemCount: filteredConditions.length,
                itemBuilder: (context, index) {
                  final condition = filteredConditions[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  condition,
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    fontFamily: 'Manrope',
                                    fontWeight: (condition == 'Bleeding' || condition == 'Broken Bone / Fracture' || condition == 'Burns' || condition == 'CPR' || condition == 'Choking' || condition == 'Diabetic Emergency' || condition == 'Ear Injuries' || condition == 'Eye Injuries' || condition == 'Mouth Injuries' || condition == 'Poisoning') ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                                if (condition == 'Bleeding' || condition == 'Broken Bone / Fracture' || condition == 'Burns' || condition == 'CPR' || condition == 'Choking' || condition == 'Diabetic Emergency' || condition == 'Ear Injuries' || condition == 'Eye Injuries' || condition == 'Mouth Injuries' || condition == 'Poisoning') ...[
                                  SizedBox(width: 4.0),
                                  Icon(
                                    (condition == 'Bleeding' && _isBleedingExpanded) || (condition == 'Broken Bone / Fracture' && _isBrokenBoneExpanded) || (condition == 'Burns' && _isBurnsExpanded) || (condition == 'CPR' && _isCPRExpanded) || (condition == 'Choking' && _isChokingExpanded) || (condition == 'Diabetic Emergency' && _isDiabeticExpanded) || (condition == 'Ear Injuries' && _isEarExpanded) || (condition == 'Eye Injuries' && _isEyeExpanded) || (condition == 'Mouth Injuries' && _isMouthExpanded) || (condition == 'Poisoning' && _isPoisoningExpanded)
                                        ? Icons.arrow_drop_up
                                        : Icons.arrow_drop_down,
                                    color: Colors.black,
                                  ),
                                ],
                              ],
                            ),
                            if ((condition == 'Bleeding' && !_isBleedingExpanded) || (condition == 'Broken Bone / Fracture' && !_isBrokenBoneExpanded) || (condition == 'Burns' && !_isBurnsExpanded) || (condition == 'CPR' && !_isCPRExpanded) || (condition == 'Choking' && !_isChokingExpanded) || (condition == 'Diabetic Emergency' && !_isDiabeticExpanded) || (condition == 'Ear Injuries' && !_isEarExpanded) || (condition == 'Eye Injuries' && !_isEyeExpanded) || (condition == 'Mouth Injuries' && !_isMouthExpanded) || (condition == 'Poisoning' && !_isPoisoningExpanded))
                              Padding(
                                padding: const EdgeInsets.only(top: 4.0),
                                child: Text(
                                  condition == 'Bleeding' ? '(minor - severe - nose)' : condition == 'Broken Bone / Fracture' ? '(closed - open - arm - leg)' : condition == 'Burns' ? '(minor - severe)' : condition == 'CPR' ? '(adult - child - infant)': condition == 'Choking' ? '(adult - infant - self)': condition == 'Diabetic Emergency' ? '(high blood sugar - low blood sugar)': condition == 'Ear Injuries' ? '(bleeding - object in ear)': condition == 'Eye Injuries' ? '(object in eye - chemical in eye)': condition == 'Mouth Injuries' ? '(bleeding - knocked out tooth)': condition == 'Poisoning' ? '(swallowed - inhaled)':'',
                                  style: TextStyle(
                                    fontSize: 16.0,
                                    fontFamily: 'Manrope',
                                  ),
                                ),
                              ),
                          ],
                        ),
                        onTap: () {
                          if (condition == 'Bleeding') {
                            setState(() {
                              _isBleedingExpanded = !_isBleedingExpanded;
                            });
                          } else if (condition == 'Broken Bone / Fracture') {
                            setState(() {
                              _isBrokenBoneExpanded = !_isBrokenBoneExpanded;
                            });
                          } else if (condition == 'Burns') {
                            setState(() {
                              _isBurnsExpanded = !_isBurnsExpanded;
                            });
                          } else if (condition == 'CPR') {
                            setState(() {
                              _isCPRExpanded = !_isCPRExpanded;
                            });
                          } else if (condition == 'Choking') {
                            setState(() {
                              _isChokingExpanded = !_isChokingExpanded;
                            });
                          } else if (condition == 'Diabetic Emergency') {
                            setState(() {
                              _isDiabeticExpanded = !_isDiabeticExpanded;
                            });
                          } else if (condition == 'Ear Injuries') {
                            setState(() {
                              _isEarExpanded = !_isEarExpanded;
                            });
                          } else if (condition == 'Eye Injuries') {
                            setState(() {
                              _isEyeExpanded = !_isEyeExpanded;
                            });
                          } else if (condition == 'Mouth Injuries') {
                            setState(() {
                              _isMouthExpanded = !_isMouthExpanded;
                            });
                          } else if (condition == 'Poisoning') {
                            setState(() {
                              _isPoisoningExpanded = !_isPoisoningExpanded;
                            });
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => _getPageForCondition(condition)),
                            );
                          }
                        },
                      ),
                      if (condition == 'Bleeding' && _isBleedingExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'Minor Bleeding', MinorBleedingPage()),
                              _buildSubtopicTile(context, 'Severe Bleeding', SevereBleedingPage()),
                              _buildSubtopicTile(context, 'Nose Bleed', NoseBleedPage()),
                            ],
                          ),
                        ),
                      ],
                      if (condition == 'Broken Bone / Fracture' && _isBrokenBoneExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'Closed Fracture', ClosedBonePage()),
                              _buildSubtopicTile(context, 'Open Fracture', OpenBonePage()),
                              _buildSubtopicTile(context, 'Arm Fracture', ArmBonePage()),
                              _buildSubtopicTile(context, 'Leg Fracture', LegBonePage()),
                            ],
                          ),
                        ),
                      ],
                      if (condition == 'Burns' && _isBurnsExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'Minor Burn', MinorBurnPage()),
                              _buildSubtopicTile(context, 'Severe Burn', SevereBurnPage()),
                            ],
                          ),
                        ),
                      ],
                      if (condition == 'CPR' && _isCPRExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'Adult CPR (puberty -> adult)', AdultCprPage()),
                              _buildSubtopicTile(context, 'Child CPR (1 year -> puberty)', ChildCprPage()),
                              _buildSubtopicTile(context, 'Infant CPR (< 1 year)', InfantCprPage()),
                            ],
                          ),
                        ),
                      ],
                      if (condition == 'Choking' && _isChokingExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'Adult Choking', ChokingAdultPage()),
                              _buildSubtopicTile(context, 'Infant Choking', ChokingInfantPage()),
                              _buildSubtopicTile(context, 'Choking Yourself', ChokingSelfPage()),
                            ],
                          ),
                        ),
                      ],
                      if (condition == 'Diabetic Emergency' && _isDiabeticExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'High Blood Sugar', HyperglycemiaPage()),
                              _buildSubtopicTile(context, 'Low Blood Sugar', HypoglycemiaPage()),
                            ],
                          ),
                        ),
                      ],
                      if (condition == 'Ear Injuries' && _isEarExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'Bleeding Ear', EarBleedingPage()),
                              _buildSubtopicTile(context, 'Object Inside Ear', EarObjectPage()),
                            ],
                          ),
                        ),
                      ],
                      if (condition == 'Eye Injuries' && _isEyeExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'Object In Eye', EyeImbedPage()),
                              _buildSubtopicTile(context, 'Chemical In Eye', EyeChemicalPage()),
                            ],
                          ),
                        ),
                      ],
                      if (condition == 'Mouth Injuries' && _isMouthExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'Mouth Bleeding', MouthBleedingPage()),
                              _buildSubtopicTile(context, 'Knocked Out Tooth', ToothPage()),
                            ],
                          ),
                        ),
                      ],
                      if (condition == 'Poisoning' && _isPoisoningExpanded) ...[
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSubtopicTile(context, 'Swallowed Poison', PoisonSwallowPage()),
                              _buildSubtopicTile(context, 'Inhaled Poison', PoisonInhalePage()),
                            ],
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  ListTile _buildSubtopicTile(BuildContext context, String subtopic, Widget page) {
    return ListTile(
      title: Text(
        subtopic,
        style: TextStyle(
          fontSize: 16.0,
          fontFamily: 'Manrope',
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
    );
  }

  Widget _getPageForCondition(String condition) {
    switch (condition) {
      case 'Abdominal Injuries':
        return AbdominalInjuriesPage();
      case 'Alcohol Overdose':
        return AlcoholOverdosePage();
      case 'Allergic Reaction':
        return AllergicReactionPage();
      case 'Altitude / Mountain Sickness':
        return AltitudeMountainSicknessPage();
      case 'Amputation':
        return AmputationPage();
      case 'Angina':
        return AnginaPage();
      case 'Animal / Human Bite':
        return AnimalHumanBitePage();
      case 'Asthma Attack':
        return AsthmaPage();
      case 'Chest Injury':
        return ChestInjuryPage();
      case 'Crush Injury':
        return CrushInjuriesPage();
      case 'Dislocation':
        return DislocationPage();
      case 'Drug Overdose':
        return DrugPage();
      case 'Fainting':
        return FaintingPage();
      case 'Frostbite':
        return FrostbitePage();
      case 'Head Injury':
        return HeadInjuryPage();
      case 'Heart Attack':
        return HeartAttackPage();
      case 'Heat Stroke':
        return HeatstrokePage();
      case 'Hypothermia':
        return HypothermiaPage();
      case 'Insect Bite / Sting':
        return InsectPage();
      case 'Jellyfish Sting':
        return JellyfishPage();
      case 'Neck / Spine Injury':
        return NeckSpinePage();
      case 'Emergency Childbirth':
        return ChildbirthPage();
      case 'Recovery Position':
        return RecoveryPage();
      case 'Seizure':
        return SeizurePage();
      case 'Shock':
        return ShockPage();
      case 'Snake Bite':
        return SnakePage();
      case 'Stroke':
        return StrokePage();
      case 'Electrical Shock':
        return ElectricalshockPage();
      default:
        return Container(); // Default empty container if no match is found
    }
  }
}
