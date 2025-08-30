import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';

class EarObjectPage extends StatelessWidget {
  const EarObjectPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Object Inside Ear',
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
              'Objects can become lodged in the ear, especially in children, but it can also happen to adults. Common objects include small toys, beads, insects, or cotton swab tips. A foreign object in the ear can cause discomfort, pain, hearing loss, and potentially lead to infection or damage to the ear canal or eardrum',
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
                      bulletPoint(context, 'Pain or itching inside ear'),
                      bulletPoint(context, 'Visible or non-visible object in ear canal'),
                      bulletPoint(context, 'Discharge from ear'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Partial or complete hearing loss in affect ear'),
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
                  numberedStep(context, 1, "Advise the victim to stay still and not move their head. If the object is visible inside the ear attempt to pull it out using tweezers\n\nIf the object is not visible do not attempt to remove it",highlight: ['Examples:'] ,Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Tilt the victim's head to the affected side and gently shake to try and dislodge the object\n\nIf there is an insect in the ear:\n"
                  "- Tilt the head so the affected ear is upward\n- Pour baby or olive oil into the ear with the insect, then tilt the ear downward to let it drain out", Colors.black,highlight: ['If there is an insect in the ear:'],),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Seek medical help if the object does not come out", Colors.black),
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
                  numberedStep(context, 1, 'Do not attempt to remove any objects using your finger or cotton swabs as this may cause it to be pushed deeper', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not put any liquid in the ear if there is bleeding or chance of a ruptured eardrum", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "If the object is not visible do not attempt to remove it", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "Do not strike the head or hit it to try and dislodge the object", Colors.black),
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
