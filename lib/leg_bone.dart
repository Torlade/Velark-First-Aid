import 'package:flutter/material.dart';
import 'text_styles.dart';

class LegBonePage extends StatefulWidget {
  const LegBonePage({Key? key}) : super(key: key);

  @override
  @override
  _LegBonePageState createState() => _LegBonePageState();
}

class _LegBonePageState extends State<LegBonePage> {
  final PageController _upperLegPageController = PageController();
  final PageController _lowerLegPageController = PageController();
  int _upperLegCurrentPage = 0;
  int _lowerLegCurrentPage = 0;

  final List<String> _upperLegImagePaths = [
    'assets/nosplint.png',
    'assets/splint.png',
  ];

  final List<String> _upperLegDescriptions = [
    'Upper leg - without splint',
    'Upper leg - with splint',
  ];

  final List<String> _lowerLegImagePaths = [
    'assets/lower.png',
    'assets/lower2.png',
  ];

  final List<String> _lowerLegDescriptions = [
    'Lower Leg - with splint',
    'Lower Leg - Step 4',
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Leg Fracture',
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
              'A leg fracture is a break in one or more of the bones in the leg, which include the femur (thighbone), tibia, and fibula (lower leg bones). '
                  'Leg fractures can result from falls, direct blows, or high-impact trauma such as vehicle accidents\n', style: TextStyles.body(context)),
              Text(
                  'Note:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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
                      bulletPoint(context, 'Severe pain at the site of the fracture, especially when moving the leg'),
                      bulletPoint(context, 'Visible deformity or abnormal positioning of the leg'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Swelling and discoloration around the injured area'),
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
                  numberedStep(context, 1, 'Advise the victim to lie down, stop moving the fractured area, and keep still', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Call emergency services if:\n- It is a hip / upper leg fracture\n- There is heavy bleeding\n- The bone is sticking out of the skin\n- The victim feels numbness or lack of sensation in the area distal to the injury'
                      '\n- The skin appears pale or blue below the fracture site  ', Colors.black, highlight: ['Call emergency services if:']),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Stop any bleeding by using sterile gauze or clean cloth to apply pressure on the wound until it stops', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "Hip / Upper leg fracture:\n➊ Gently position the injured limb with the uninjured one. Slide bandages or strips of cloth underneath the victim at the ankles, calves (lower leg), knees, above and below the fracture, and hips\n➋ Place padding between the legs (clothes, rolled up blanket, pillow cases)\n➌ "
                        "Tie the bandages with the knot on the uninjured side, make a figure 8 bandage for the ankles\n\nIf splint materials are available:\n➊ Slip bandages underneath the victim's ankles, calves (lower leg), knees, above and below the fracture, hips, and chest\n➋ Insert padding between the legs and place the shorter splint underneath the groin between the thighs and the longer splint underneath the armpit of the injured side\n➌ Tie off all bandages, make a figure 8 bandage for the ankles",
                    Colors.black,
                    highlight: ['Hip / Upper leg fracture:', 'If splint materials are available:'],
                  ),
                  const SizedBox(height: 20.0), // Small gap between steps
                  _buildUpperLegSlideshow(),
                  const SizedBox(height: 10.0), // Small gap between steps
                  numberedStep(context, 4,
                      "Lower leg fracture: \n➊ Advise the victim to lie down, stop moving the fractured area, and keep still\n➋ Gently position the injured limb with the uninjured one. Slide bandages or strips of cloth underneath the victim at the feet, ankles, knees, above and below the fracture \n➌ Insert padding in between the legs and tie off the bandages on the uninjured side, make a figure 8 bandage for the ankles"
                          "\n\nIf splint materials are available:\n➊ Obtain a splint, this may be a wood plank or any hard material which has a length sufficient to cover the ankle to the knee\n"
                          "➋ Place padding on the splint (rolled cloth, pillowcase)\n➌ Slip 3 cloths underneath the splint at the level of the ankle and above and below the fracture\n➍ Position the injured leg on the splint and tie off the bandages, use a figure 8 at the ankle",Colors.black,
                      highlight: ['Lower leg fracture:', 'If splint materials are available:']
                  ),
                  const SizedBox(height: 20.0), // Small gap between steps
                  _buildLowerLegSlideshow(),
                  const SizedBox(height: 10.0), // Small gap between steps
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
                  numberedStep(context, 1, 'Do not realign the leg or bones yourself, this can cause further damage and worsen the injury', Colors.black),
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

  Widget _buildUpperLegSlideshow() {
    return Column(
      children: [
        SizedBox(
          height: 250.0,
          width: double.infinity, // Ensure the image takes full width
          child: PageView.builder(
            controller: _upperLegPageController,
            onPageChanged: (index) {
              setState(() {
                _upperLegCurrentPage = index;
              });
            },
            itemCount: _upperLegImagePaths.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Container(
                        padding: EdgeInsets.zero, // No padding for the image container
                        child: Image.asset(
                          _upperLegImagePaths[index],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    _upperLegDescriptions[index],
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
          children: List.generate(_upperLegImagePaths.length, (index) {
            return Padding(
              padding: const EdgeInsets.all(4.0),
              child: CircleAvatar(
                radius: 5.0,
                backgroundColor: _upperLegCurrentPage == index ? Colors.blue : Colors.grey,
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildLowerLegSlideshow() {
    return Column(
      children: [
        SizedBox(
          height: 250.0,
          width: 250.0,
          child: PageView.builder(
            controller: _lowerLegPageController,
            onPageChanged: (index) {
              setState(() {
                _lowerLegCurrentPage = index;
              });
            },
            itemCount: _lowerLegImagePaths.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        _lowerLegImagePaths[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    _lowerLegDescriptions[index],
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
          children: List.generate(_lowerLegImagePaths.length, (index) {
            return Padding(
              padding: const EdgeInsets.all(4.0),
              child: CircleAvatar(
                radius: 5.0,
                backgroundColor: _lowerLegCurrentPage == index ? Colors.blue : Colors.grey,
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
