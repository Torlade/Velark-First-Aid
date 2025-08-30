import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';
import 'arm_bone.dart';
import 'leg_bone.dart';

class OpenBonePage extends StatelessWidget {
  const OpenBonePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Open Fracture',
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
              'An open fracture occurs when a broken bone pierces through the skin, creating an open wound. This type of fracture is serious due to the risk of infection and significant blood loss.'
                  ' Immediate and proper first aid is crucial to control bleeding, prevent infection, and stabilize the injury',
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
                      bulletPoint(context, 'Broken bone visible through skin'),
                      bulletPoint(context, 'Signs of shock in severe cases - pale, clammy skin, rapid heartbeat, weak pulse, dizziness and confusion'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Visible deformity or unnatural angle of the injured limb'),
                      bulletPoint(context, 'Bleeding from wound'),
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
                  numberedStep(context, 1, 'Call emergency services immediately', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Treat any severe bleeding if present by applying direct pressure around the wound. Take care to avoid pressing directly on the protruding bone', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Cover the wound with sterile gauze or clean cloth', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, 'Place more sterile gauze / dressing or clean cloth over and around the wound for padding', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Bandage over the dressing or cloth firmly but not too tightly to impair circulation', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, [
                    TextSpan(text:'Immobilize the injured limb similarly to ',style: TextStyle(fontSize: 17.0, fontFamily: 'Manrope',color: Colors.black)),
                    linkText(context, 'Arm', ArmBonePage()),
                    TextSpan(text: ' or ',style: TextStyle(fontSize: 17.0, fontFamily: 'Manrope',color: Colors.black)),
                    linkText(context, 'Leg', LegBonePage()),
                    TextSpan(text: ' fractures',style: TextStyle(fontSize: 17.0, fontFamily: 'Manrope',color: Colors.black)),
                  ], Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 7, 'Take steps to prevent shock:\nLay the victim down, raise their legs (unless a head, neck, back, or leg injury is suspected), cover the victim with clothes or a blanket', Colors.black),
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
                  numberedStep(context, 1, 'Do not attempt to realign the bones yourself, this can cause further damage and worsen the injury', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not move the victim if a head, neck, or back injury is suspected', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Do not apply pressure or touch any protruding bone', Colors.black),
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

  Widget numberedStep(BuildContext context, int number, dynamic text, Color color, {List<String>? highlight}) {
    List<InlineSpan> spans = [];

    if (highlight != null && highlight.isNotEmpty && text is String) {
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
    } else if (text is List<InlineSpan>) {
      spans = text;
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

  // Helper function to create a link text with background color
  TextSpan linkText(BuildContext context, String text, Widget page) {
    return TextSpan(
      text: text,
      style: TextStyle(
        fontSize: 17.0,
        color: Colors.white,
        fontFamily: 'Manrope',
        fontWeight: FontWeight.bold,
        backgroundColor: Colors.blue,
        decoration: TextDecoration.none,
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
