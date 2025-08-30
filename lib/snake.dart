import 'package:flutter/material.dart';
import 'text_styles.dart';

class SnakePage extends StatelessWidget {
  const SnakePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Snake Bite',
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
              "Snake bites, although most of the time not serious, can be life-threatening especially if the snake is venomous. All snake bites should be considered venomous just to be safe."
                  " Prompt and correct first aid is crucial to minimize the spread of venom",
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
                      bulletPoint(
                          context, '2 puncture wounds which may bleed or not'),
                      bulletPoint(
                          context, 'Pain, redness, and swelling at bite'),
                      bulletPoint(context, 'Numbness around bite site'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Difficulty breathing'),
                      bulletPoint(context, 'Muscle weakness or paralysis'),
                      bulletPoint(context, 'Nausea or vomiting'),
                      bulletPoint(context, 'Excessive drooling and sweating'),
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
                    "Encourage the victim to stay calm and still, normally in a semi-sitting position with legs lying straight and back tilted at 45 degrees\n\nKeep the affected area below the level of the heart",
                    Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3,
                    "Remove any rings, watches, or tight clothing around the bite site",
                    Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4,
                      "Wash the bite area gently with running water and soap",
                      Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5,
                      "If available, use a roller elastic bandage starting just above the bite and wrapping upwards. The bandage should be firm but not too tight as to restrict blood flow, you should be able to fit your fingers underneath the bandage",
                      Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6,
                      "Take a picture or identify the snake's features such as color, size, and shape. Do not try and capture or kill the snake\n\nNotify medical professionals of this information when they arrive",
                      Colors.black),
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
                      'Do not suck out the venom, this is a common myth but is actually ineffective',
                      Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                      context, 2, "Do not apply a tourniquet", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3,
                      "Do not try to catch or hunt the snake. Even if the snake is dead take care as the head can still bite for hours afterwards",
                      Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4,
                      "Do not give alcohol or caffeine to the victim",
                      Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5,
                      "Do not apply a cold compress or use ice on the wound",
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

  Widget numberedStep(BuildContext context, int number, String text,
      Color color, {List<String>? highlight}) {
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
                    fontSize: 17.0, fontWeight: FontWeight.bold, color: color),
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
