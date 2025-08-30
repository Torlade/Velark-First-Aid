import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';
import 'adult_cpr.dart'; // Import CPR page

class AlcoholOverdosePage extends StatelessWidget {
  const AlcoholOverdosePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Alcohol Overdose',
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
            RichText(
              text: TextSpan(
                style: TextStyles.body(context).copyWith(color: Colors.black),
                children: [
                  TextSpan(
                    text:
                    "Alcohol overdose, also called alcohol poisoning, happens when someone consumes too much alcohol in a short time. This can slow down vital body functions, which may lead to serious and life-threatening issues like breathing difficulties, low body temperature, seizures, or even coma\n\n",
                  ),
                  TextSpan(
                    text: "Note:\n",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontFamily: 'Manrope',
                    ),
                  ),
                  TextSpan(
                    text:
                    "Hypoglycemia (low blood glucose / sugar levels) may mimic the symptoms of alcohol intoxication. If the patient is diabetic, ensure their blood glucose levels are monitored.",
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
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
                      bulletPoint(context, 'Confusion, aggression, and inability to respond properly'),
                      bulletPoint(context, 'Unconsciousness'),
                      bulletPoint(context, 'Slow or irregular breathing and heart rate'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Hypothermia (low temperature and pale skin)'),
                      bulletPoint(context, 'Seizures'),
                      bulletPoint(context, 'Vomiting'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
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
                  numberedStep(context, 1, 'If the victim is unconscious, call emergency services immediately', Colors.black),
                  const SizedBox(height: 4.0),
                  numberedStep(context, 2, 'Ensure the scene is safe before approaching. Intoxicated victims can be hostile or unpredictable', Colors.black),
                  const SizedBox(height: 4.0),
                  numberedStep(
                      context,
                      3,
                      "If unconscious:\nPlace victim in the recovery position to the side and ensure the airway is open\n\nIf conscious:\nHelp the victim arrange themselves in an upright sitting position, assisting them to lean forward when vomiting to prevent choking",
                      Colors.black,
                      highlight: ['If unconscious:', 'If conscious:']
                  ),
                  const SizedBox(height: 4.0),
                  numberedStep(context, 4, "Use blankets or clothes to cover the victim to maintain body temperature, especially if outdoors or in a cold environment", Colors.black),
                  const SizedBox(height: 4.0),
                  numberedStep(
                    context,
                    5,
                    "Regularly check the victim's breathing, pulse, and responsiveness. If breathing stops, begin ",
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
                    additionalText: " and continue until the victim resumes breathing or emergency help arrives",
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
                  numberedStep(context, 1, 'Do not leave the victim alone, their condition can worsen rapidly', Colors.black),
                  const SizedBox(height: 4.0),
                  numberedStep(context, 2, 'Do not let the victim "sleep it off." Alcohol poisoning can worsen while the person is unconscious, potentially leading to coma or death', Colors.black),
                  const SizedBox(height: 4.0),
                  numberedStep(context, 3, 'Do not give coffee or other stimulants. These do not counteract the effects of alcohol and can worsen dehydration', Colors.black),
                  const SizedBox(height: 4.0),
                  numberedStep(context, 4, 'Do not induce vomiting as this can cause choking or aspiration (inhaling vomit into the lungs)', Colors.black),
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
