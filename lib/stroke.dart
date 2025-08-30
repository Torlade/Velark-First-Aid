import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';

class StrokePage extends StatelessWidget {
  const StrokePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Stroke',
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
              "A stroke occurs when blood flow to a part of the brain is interrupted or reduced, depriving brain tissue of oxygen and nutrients. Within minutes, brain cells begin to die. "
                  "Strokes can cause lasting brain damage, long-term disability, or death. The two main types of strokes are ischemic (caused by a blood clot) and hemorrhagic (caused by bleeding in the brain)",
                style: TextStyles.body(context),
            ),
            Text(
                '\nF.A.S.T for recognizing a stroke:\n', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(
                'F = Face drooping', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text("One side of the face droops or feels numb",
              style: TextStyles.body(context),
            ),
            Text(
                'A = Arm weakness', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text("One arm feels weak or numb",
              style: TextStyles.body(context),
            ),
            Text(
                'S = Speech difficulty', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text("Slurred or strange speech",
              style: TextStyles.body(context),
            ),
            Text(
                'T = Time to call emergency services', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text("If any signs are observed, call emergency services immediately",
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
                      bulletPoint(context, 'F.A.S symptoms as above'),
                      bulletPoint(context, 'Blurred vision'),
                      bulletPoint(context, 'Numbness or weakness down one side of the body'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Confusion'),
                      bulletPoint(context, 'Headache'),
                      bulletPoint(context, 'Dizziness and loss of balance / coordination'),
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
                  numberedStep(context, 1, "Ask the person to smile to see if one side of the face droops, while the other side behaves normally\n\nAsk the person to raise both arms to see if one drifts downward, or they may only be able to raise one arm"
                      "\n\nAsk the person to repeat a simple sentence or ask a simple question such as their name, check if they can respond normally" ,Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Call emergency services if any of the symptoms are present based on F.A.S.T", Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Keep the victim comfortable and reassured while waiting for help to arrive\n\nDo not give them anything to eat or drink", Colors.black,),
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
                  numberedStep(context, 1, 'Do not give any food, drink, or medication as it may cause choking', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not wait for symptoms to go away, seek medical attention immediately", Colors.black),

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
        fontSize: 16.0,
        color: Color(0xFF414141),
        fontFamily: 'Manrope',fontWeight: FontWeight.bold,fontStyle: FontStyle.italic,
        backgroundColor: Colors.yellow,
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
