import 'package:flutter/material.dart';
import 'text_styles.dart';

class ArmBonePage extends StatefulWidget {
  const ArmBonePage({Key? key}) : super(key: key);

  @override
  _ArmBonePageState createState() => _ArmBonePageState();
}

class _ArmBonePageState extends State<ArmBonePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> _imagePaths = [
    'assets/broadnew.png',
    'assets/armstep_2.png',
    'assets/armstep_3.png',
    'assets/armstep_4.png',
    'assets/armstep_5.png',
    'assets/armstep_6.png',
  ];

  final List<String> _descriptions = [
    'Standard triangular bandage',
    'Step 2',
    'Step 3',
    'Step 4',
    'Step 5',
    'Step 6',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Arm Fracture',
          style: TextStyles.title(context),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10.0),
            TextStyles.subtitleContainer(context, 'Overview'),
            const SizedBox(height: 10.0),
            Text(
              'An arm fracture involves a break in one or more of the bones in the upper or lower arm. Steps include controlling any bleeding and '
                  'immobilizing the arm using a splint and sling',
              style: TextStyles.body(context),
            ),
            Text(
                '\nNote:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text("A splint functions to prevent movement of a limb and can be made from items in an emergency situation. These include "
                "metal pipes, wooden planks, poles, boards, or branches. A soft splint may also be made using blankets or pillows, wrapping it around the injured limb and taping it in place",
              style: TextStyles.body(context),
            ),
            const SizedBox(height: 20.0),
            TextStyles.subtitleContainer(context, 'Signs and Symptoms'),
            const SizedBox(height: 10.0),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Severe pain at the fracture site, especially with movement or pressure'),
                      bulletPoint(context, 'Swelling and bruising around the fracture area'),
                      bulletPoint(context, 'Difficulty moving the arm or wrist'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Visible deformity or abnormal angulation of the arm'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0), // Add space before the new subtitle
            TextStyles.aidsubtitleContainer(context, 'First Aid  🩹'),
            const SizedBox(height: 10.0),

            // Container with rounded edges and color
            Container(
              padding: const EdgeInsets.all(14.5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFF8F), // Background color
                borderRadius: BorderRadius.circular(8.0), // Rounded edges
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  numberedStep(context, 1, 'Advise the victim to stop moving the fractured area and keep still', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Call emergency services if:\n- There is heavy bleeding\n- The bone is sticking out of the skin\n- The victim feels numbness or lack of sensation in the area distal to the injury'
                      '\n- The skin appears pale or blue below the fracture site  ', Colors.black, highlight: ['Call emergency services if:']),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Stop any bleeding by using sterile gauze or clean cloth to apply pressure on the wound until it stops', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "Sling and splint techniques:\n\nTriangular bandage sling:\n➊ Obtain a triangular bandage. One can be made by cutting out a square with 40 inch sides (102 cm) from a clean cloth or pillowcase and folding it horizontally into a triangle\n➋ Bring the top end of the bandage around the back of the neck. Ask the victim to support the injured arm with their other hand and slide the bandage underneath the arms. The top point of the triangle should be underneath the elbow of the injured arm\n➌ "
                        "Bring the lower end of the bandage over the injured side forearm to meet the top end of the bandage at the shoulder\n➍ Tie both ends of the bandage together above their shoulder\n➎ Adjust the length of the sling so the arm is supported up to the little finger\n➏ Twist and tuck in the other edge\n\n(Steps shown below)",
                    Colors.black,
                    highlight: ['Sling and splint techniques:', 'Triangular bandage sling:'],
                  ),
                  const SizedBox(height: 20.0), // Small gap between steps
                  _buildImageSlideshow(),
                  const SizedBox(height: 10.0), // Small gap between steps
                  numberedStep(context, 4,
                    "Belt sling:\n➊ Fasten the buckle behind the victim's neck\n➋ Twist the belt once so a loop is formed and insert the wrist or forearm of the injured arm into it\n➌ Adjust the belt buckle so the arm is supported at a 90 degree angle\n\n"
                        "Newspaper splint:\n➊ Fold a newspaper or magazine into a U shape and insert the injured arm into it\n➋ Use bandages or tape over the arm to secure in place",Colors.black
                  ,highlight: ['Belt sling:', 'Newspaper splint:']),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Cold packs or ice wrapped in cloth can be used on the injured area, 20 minutes at a time with breaks of 20 minutes in between', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, 'Seek medical attention even for non-emergency fractures', Colors.black),
                ],
              ),
            ),
            const SizedBox(height: 20.0),
            TextStyles.donotsubtitleContainer(context, 'Do Not  ⚠'),
            const SizedBox(height: 10.0),
            Container(
              padding: const EdgeInsets.all(14.5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFADAD), // Background color
                borderRadius: BorderRadius.circular(8.0), // Rounded edges
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  numberedStep(context, 1, 'Do not realign the arm or bones yourself, this can cause further damage and worsen the injury', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not apply ice directly to the skin, use a cloth or towel instead', Colors.black),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSlideshow() {
    return Column(
      children: [
        SizedBox(
          height: 250.0,
          width: 250.0,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: _imagePaths.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0), // Adjust the radius as needed
                      child: Image.asset(
                        _imagePaths[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    _descriptions[index],
                    style: TextStyle(fontSize: 16, fontFamily: 'Manrope', fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 10.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_imagePaths.length, (index) {
            return Padding(
              padding: const EdgeInsets.all(4.0),
              child: CircleAvatar(
                radius: 5.0,
                backgroundColor: _currentPage == index ? Colors.blue : Colors.grey,
              ),
            );
          }),
        ),
      ],
    );
  }


  Widget bulletPoint(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(fontSize: 16.0),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyles.body(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget numberedStep(BuildContext context, int number, String text, Color color, {List<String>? highlight}) {
    List<TextSpan> spans = [];

    if (highlight != null && highlight.isNotEmpty) {
      int start = 0;
      for (String phrase in highlight) {
        int index = text.indexOf(phrase, start);
        if (index >= 0) {
          if (index > start) {
            spans.add(TextSpan(
              text: text.substring(start, index),
              style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope'),
            ));
          }
          spans.add(TextSpan(
            text: phrase,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0, color: color, fontFamily: 'Manrope'),
          ));
          start = index + phrase.length;
        }
      }
      if (start < text.length) {
        spans.add(TextSpan(
          text: text.substring(start),
          style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope'),
        ));
      }
    } else {
      spans.add(TextSpan(
        text: text,
        style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope'),
      ));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Align(
              alignment: Alignment.center,
              child: Text(
                '$number',
                style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.bold, color: color),
              ),
            ),
          ),
          const SizedBox(width: 10.0), // Space between number and text
          Expanded(
            child: Baseline(
              baseline: 26.5,
              baselineType: TextBaseline.alphabetic,
              child: RichText(
                text: TextSpan(children: spans),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
