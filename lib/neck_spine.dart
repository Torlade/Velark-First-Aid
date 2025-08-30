import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';
import 'adult_cpr.dart';

class NeckSpinePage extends StatelessWidget {
  const NeckSpinePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Neck / Spine Injury',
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
              'Neck and spine injuries are serious and potentially life-threatening conditions that require careful handling. These injuries can result from trauma, such as falls, car accidents, or sports injuries. The primary goal in managing neck and spine injuries is to prevent further movement of the spinal cord, which could lead to paralysis or other severe complications',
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
                      bulletPoint(context, 'Severe pain in neck or back'),
                      bulletPoint(context, 'Tingling or numbness in the limbs'),
                      bulletPoint(context, 'Paralysis of body parts'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context,
                          'Loss of bladder control (urinating / peeing)'),
                      bulletPoint(context, 'Breathing difficulties'),
                      bulletPoint(context, 'Bruising over injured area'),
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
                  numberedStep(
                      context, 1, "Call emergency services immediately",
                      Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2,
                    "If the victim is conscious:\n➊ Advise the victim to stay as still as possible and not move their head or neck\n➋ Kneel in front of the victim's head with your elbows on the ground or your knees, place both hands on the sides of their head to keep the neck still"
                        "\n➌ Place rolled up towels, clothes, or blankets at the side of the victim's head\n➍ Continue supporting the victim's neck until medical help arrives",
                    highlight: ['If the victim is conscious:'], Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3,
                    "If the victim is unconscious:\n➊ Kneel in front of the victim's head with your elbows on the ground or your knees, place both hands on the sides of their head to keep the neck still"
                        "\n➋ Open their airway using the jaw-thrust technique:\n- Place your fingers under the jaw at the bottom angle of the mandible (jaw bone)\n- Gently lift the jaw upward to open the airway, make sure the victim's head and neck do not tilt and remain still\n➌ Continue supporting the victim's neck until medical help arrives",
                    highlight: ['If the victim is unconscious:'],
                    Colors.black,),

                  const SizedBox(height: 20.0),
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/head.png',
                        width: 270,
                        height: 150,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Neck and spine support',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context, 4,
                    "If the victim stops breathing begin ",
                    Colors.black,
                    link: TextSpan(
                      text: 'CPR' ,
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
                              builder: (context) => AdultCprPage(),
                            ),
                          );
                        },
                    ),
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5,
                    "If the victim begins vomiting or choking on their blood, turn them to their side using the log roll technique, which requires at least 1 other person:\n➊ Fold the victim's arms across their chest\n➋ Position one person at the head to support it and one person or multiple people along the victim's chest, hips, and legs. The helpers positioned along the body should place their hands on the opposite side of the victim\n➌ Turn the victim to their side together in one motion making sure their head, neck, and back are in line. The helpers positioned along the body should turn the victim towards themselves",
                    Colors.black, highlight: ['log roll technique']),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6,
                    "Continue supporting the victim's neck until medical help arrives",
                    Colors.black,),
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
                  numberedStep(context, 1,
                      'Do not move the person unless they are in immediate danger and it is necessary',
                      Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2,
                      "Do not remove any helmets if the victim is wearing any",
                      Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3,
                      "Do not bend, twist, or tilt / lift the victim's head",
                      Colors.black),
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

  Widget numberedStep(BuildContext context, int number, String text, Color color,
      {List<String>? highlight, TextSpan? link, TextSpan? link2, String? additionalText}) {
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
                fontSize: 17.0,
                color: color,
                fontFamily: 'Manrope',
              ),
            ));
          }
          spans.add(TextSpan(
            text: phrase,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17.0,
              color: color,
              fontFamily: 'Manrope',
            ),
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

    // Add link2 after the additionalText
    if (link2 != null) {
      spans.add(link2);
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
                style: TextStyle(
                  fontSize: 17.0,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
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
