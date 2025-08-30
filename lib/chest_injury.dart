import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';
import 'adult_cpr.dart';

class ChestInjuryPage extends StatelessWidget {
  const ChestInjuryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Chest Injury',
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
              'Chest injuries can involve damage to the ribs, lungs, heart, or other structures within the chest cavity. '
                  'This can result from blunt trauma (car accidents, falls) or penetrating trauma (stab wounds, gunshots)',
              style: TextStyles.body(context),
            ),
            Text(
                '\nNote:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text("Pneumothorax is a condition which can occur as a result of a penetrating chest injury from a gunshot, knife injury, or rib fracture. This happens when air enters the area between the lungs and chest wall which causes the lungs to collapse. This is life-threatening and requires immediate medical attention",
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
                      bulletPoint(context, 'Intense pain at the injury site, especially when breathing, moving, or coughing'),
                      bulletPoint(context, 'Coughing up blood'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Shortness of breath or difficulty breathing'),
                      bulletPoint(context, 'Rapid or weak pulse'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15.0), // Add space before the new subtitle
            const Text(
              'Pneumothorax',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10.0), // Add space before the new subtitle
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Sound of air being sucked into chest during breathing'),
                      bulletPoint(context, 'Bubbling blood around the wound'),
                      bulletPoint(context, 'Fast heart beat'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Sharp shoulder or chest pain'),
                      bulletPoint(context, 'Bluish discoloration of skin due to lack of oxygen'),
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
              numberedStep(
                context,
                2,
                "If the victim is unconscious and not breathing begin ",
                Colors.black,
                link: TextSpan(
                  text: 'CPR',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    backgroundColor: Colors.blue,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AdultCprPage(),
                        ),
                      );
                    },
                ),
                additionalText: " \n\nFor an unconscious breathing victim, roll them on to their injured side to help with breathing",),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Stop any bleeding using the victim's own hand to put pressure on the wound or your own gloved hand", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, 'Ask the victim to sit down and lean towards the injured side', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'For pneumothorax:\n➊ Obtain a piece of foil or plastic large enough to cover the chest wound with air escaping (bank / plastic card, plastic wrap / foil, part of plastic bag, snack foil wrapper, etc.)\n➋ Place the foil / plastic over the wound and tape it on 3 sides, leaving one side open\n'
                      '\nThis allows air to escape from the wound but prevents air from being sucked in', highlight: ['For pneumothorax'],Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    6,
                    "If the victim stops breathing be prepared to give ",
                    Colors.black,
                    link: TextSpan(
                      text: 'CPR',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        backgroundColor: Colors.blue,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AdultCprPage(),
                            ),
                          );
                        },
                    ),

                  ),                ],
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
                  numberedStep(context, 1, 'Do not move the victim unnecessarily to prevent further damage', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not remove any objects impaled in the chest', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not allow the victim to eat or drink as surgery may be required later', Colors.black),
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

  Widget numberedStep(BuildContext context, int number, String text,
      Color color, {List<String>? highlight, TextSpan? link, String? additionalText}) {
    List<TextSpan> spans = [];

    if (highlight != null && highlight.isNotEmpty) {
      int start = 0;
      for (String phrase in highlight) {
        int index = text.indexOf(phrase, start);
        if (index >= 0) {
          if (index > start) {
            spans.add(TextSpan(
              text: text.substring(start, index),
              style: TextStyle(
                  fontSize: 17.0, color: color, fontFamily: 'Manrope'),
            ));
          }
          spans.add(TextSpan(
            text: phrase,
            style: TextStyle(fontWeight: FontWeight.bold,
                fontSize: 17.0,
                color: color,
                fontFamily: 'Manrope'),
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

    // If a link is provided, add it to the spans
    if (link != null) {
      spans.add(link);
    }

    if (additionalText != null) {
      spans.add(TextSpan(
        text: additionalText,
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
                style: TextStyle(fontSize: 17.0,
                    fontWeight: FontWeight.bold,
                    color: color),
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
