import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:studio_projects/adult_cpr.dart';
import 'text_styles.dart';

class HeartAttackPage extends StatelessWidget {
  const HeartAttackPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Heart Attack',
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
              'A heart attack occurs when the blood flow to a part of the heart is blocked, often by a blood clot or buildup of plaque in the arteries of the heart. This can cause damage to the heart muscle and is a medical emergency. '
                  "A heart attack feels like angina but the symptoms don't go away with rest or medication. Quick response can save lives and limit damage to the heart",
              style: TextStyles.body(context),
            ),
            Text(
                '\nNote:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text("An AED (Automated external defibrillator) is a portable electrical device usually available in public spaces which can help "
                "save victims from a cardiac arrest or heart attack by delivering a shock to re-establish a normal heart beat. The device is user-friendly and contains instructions",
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
                      bulletPoint(context, 'Chest pain, feeling of tightness'),
                      bulletPoint(context, 'Pain radiating to jaw, neck, back, or arms'),
                      bulletPoint(context, 'Difficulty breathing'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Cold and sweaty skin'),
                      bulletPoint(context, 'Fatigue'),
                      bulletPoint(context, 'Faintness or dizziness'),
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
                  numberedStep(context, 1, "Call emergency services immediately, or take the victim to the hospital\n\nDo not drive if you yourself are suffering a heart attack unless absolutely necessary",highlight: ['Examples:'] ,Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Help the victim sit in a comfortable, semi-sitting position with a tilted back and bent knees. Support their back and knees with cushions or padding", Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Allow the victim to take any prescribed medication such as nitroglycerin tablets or sprays\n\nIf the victim is not carrying any prescribed medication allow them to take one full dose adult aspirin tablet (325 mg) if available, advising them to chew it slowly\n\nThe victim should not take aspirin if they have a known allergy to it or been advised by the doctor to not take aspirin",highlight: ['If there is an insect in the ear:'], Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "If the victim loses consciousness and stops breathing begin ",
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
                    additionalText: " Use an AED if there is one nearby",
                  ),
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
                  numberedStep(context, 1, 'Do not delay medical help even if the victim denies their condition, symptoms may worse considerably in a short time', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not wait to see if the victim's symptoms improves", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Do not perform any physical activities", Colors.black),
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
