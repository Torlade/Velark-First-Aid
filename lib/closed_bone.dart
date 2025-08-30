import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';
import 'arm_bone.dart';
import 'leg_bone.dart';

class ClosedBonePage extends StatelessWidget {
  const ClosedBonePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Closed Fracture',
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
              'A closed bone fracture occurs when the bone breaks / fractures but does not penetrate through the skin. '
                  'It is one of the most common types of fractures and can occur due to trauma, falls, or sporting injuries',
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
                      bulletPoint(context, 'Intense pain at the fracture site, increased with movement'),
                      bulletPoint(context, 'Swelling and bruising around the fracture area'),
                      bulletPoint(context, 'Signs of shock in severe cases - pale, clammy skin, rapid heartbeat, weak pulse, dizziness and confusion'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Limited movement of affected limb / joint'),
                      bulletPoint(context, 'Grating noise or feeling at bone ends'),
                      bulletPoint(context, 'Visible deformity or angulation of limb'),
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
                  numberedStep(context, 2, 'Call emergency services if:\n- There is heavy bleeding\n- The bone is sticking out of the skin\n- The victim feels numbness or lack of sensation in the area distal to the injury\n- Suspected fracture in the head, neck, back, pelvis, hip, or thigh'
                      '\n- The skin appears pale or blue below the fracture site  ', Colors.black, highlight: ['Call emergency services if:']),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Support the joints above and below the fracture site with your hands to prevent movement', Colors.black),
                  const SizedBox(height: 18.0), // Small gap between steps
                  RichText(
                    text: TextSpan(
                      text: '           For ',
                      style: TextStyle(fontSize: 17.0, color: Colors.black, fontFamily: 'Manrope'),
                      children: [
                        linkText(context, ' Arm ', const ArmBonePage()),
                        TextSpan(text: ' or ', style: TextStyle(fontSize: 17.0, color: Colors.black, fontFamily: 'Manrope')),
                        linkText(context, ' Leg ', const LegBonePage()),
                        TextSpan(text: ' fractures', style: TextStyle(fontSize: 17.0, color: Colors.black, fontFamily: 'Manrope')),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15.0), // Small gap between steps
                  numberedStep(context, 4, 'Cold packs or ice wrapped in cloth can be used on the injured area, 20 minutes at a time with breaks of 20 minutes in between', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Monitor and watch for signs of shock. If present, elevate an uninjured limb\n\nFor upper limb fractures the legs may be elevated, but not for leg fractures', Colors.black),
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
                  numberedStep(context, 1, 'Do not realign the bones yourself, this can cause further damage and worsen the injury', Colors.black),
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

  TextSpan linkText(BuildContext context, String text, Widget page) {
    return TextSpan(
      text: text,
      style: TextStyle(
        fontSize: 17.0,
        color: Color(0xFFFFFFFF),
        fontFamily: 'Manrope',fontWeight: FontWeight.bold,
        backgroundColor: Colors.blue,
      ),
      recognizer: TapGestureRecognizer()
        ..onTap = () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
    );
  }
}
