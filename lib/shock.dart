import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';

class ShockPage extends StatelessWidget {
  const ShockPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Shock',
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
              "Shock is a life-threatening condition that occurs when the body is not getting enough blood flow. "
                  "This can result from trauma, blood loss, heart attack, severe allergic reactions, major burns, excessive diarrhea or vomiting, and infections. It can cause organ failure and death if untreated",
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
                      bulletPoint(context, 'Rapid, weak pulse'),
                      bulletPoint(context, 'Pale, cold, clammy skin which may turn blue / grey (especially lips)'),
                      bulletPoint(context, 'Rapid, shallow breathing'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Reduced levels of consciousness'),
                      bulletPoint(context, 'Nausea or vomiting'),
                      bulletPoint(context, 'Confusion or anxiety'),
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
                  numberedStep(context, 1, "Call emergency services immediately" ,Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Treat any possible causes of the shock such as severe bleeding or burns", Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "No head, neck, back, leg, or hip injuries:\n- Lie the victim down on a rug or carpet if available\n- Raise and support their legs above the level of their heart (about 30 cm / 12 inches)"
                      "\n\nHead, neck, back, leg, or hip injuries present:\n- Support the victim's head and body in the position found, do not elevate their legs\n\nIf the victim is pregnant help her lie down while leaning towards her left side to prevent blood flow restriction", highlight:['No head, neck, back, leg, or hip injuries:','Head, neck, back, leg, or hip injuries present:'] , Colors.black,),
                  const SizedBox(height: 20.0), // Small gap between steps
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/shock.png',
                        width: 270,
                        height: 200,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Leg elevation',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),

                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "Loosen any tight clothing around the neck, chest, and waist", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, "Use blankets or coats to cover the person and keep them warm but do not overheat or use direct heat sources",Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, "Keep the person calm and reassured as anxiety can worsen the situation\n\nAvoid giving the victim anything to eat or drink",Colors.black),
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
                  numberedStep(context, 1, 'Do not delay seeking medical help or wait for symptoms to improve', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not give anything by mouth to the victim like food, drinks, or medication", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Do not give them food or water until they have full regained consciousness and are alert", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "Do not move the victim unnecessarily unless they are in immediate danger, especially if they have a back or leg injury", Colors.black),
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
