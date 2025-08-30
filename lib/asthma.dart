import 'package:flutter/material.dart';
import 'text_styles.dart';

class AsthmaPage extends StatelessWidget {
  const AsthmaPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Asthma Attack',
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
              'Asthma is a chronic respiratory condition characterized by inflammation and narrowing of the airways, which can cause difficulty breathing. '
                  'Symptoms of an asthma attack can vary from mild to severe and may include wheezing, coughing, chest tightness, and shortness of breath. Asthma attacks can be triggered by various factors, including allergens, exercise, cold air, and respiratory infections',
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
                      bulletPoint(context, 'Wheezing/Whistling sound when breathing, especially when exhaling'),
                      bulletPoint(context, 'Persistent coughing'),
                      bulletPoint(context, 'Feeling of pressure or tightness in the chest'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Difficulty in breathing and speaking'),
                      bulletPoint(context, 'Increased breathing and heart rate'),
                      bulletPoint(context, 'Blue/Grey discoloration of lips, face, nails'),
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
                  numberedStep(context, 1, 'Keep the victim calm and assist them in using their inhaler, or with a spacer if available. Ask the victim to breathe slowly and deeply', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Position the victim in a sitting position upright, do not let them lie down', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'If symptoms persist after a few minutes, allow the victim to take another puff', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "Call emergency services if:\n- The asthma attack is severe\n- The inhaler has no effect on the victim's symptoms\n- Victim is exhausted or breathless\n- The victim is not carrying their inhaler",
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Ask the victim to continue taking puffs every 30 - 60 seconds while waiting for paramedics to arrive', Colors.black),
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
                  numberedStep(context, 1, 'Do not expose to triggers, avoid known triggers such as smoke, pollen, dust mites, or cold air', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not ignore any signs or symptoms, even mild symptoms can worsen rapidly without treatment', Colors.black),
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

  Widget numberedStep(BuildContext context, int number, String text, Color color) {
    List<TextSpan> spans = [];
    Map<String, TextStyle> boldPhrases = {
      "Call emergency services if:": TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0, color: color, fontFamily: 'Manrope'),
    };

    text.split('\n').forEach((line) {
      boldPhrases.forEach((phrase, style) {
        if (line.startsWith(phrase)) {
          spans.add(TextSpan(text: phrase, style: style));
          spans.add(TextSpan(text: line.substring(phrase.length), style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope')));
          spans.add(TextSpan(text: '\n')); // Add new line after each part
        }
      });
      if (!line.contains("Call emergency services if:")) {
        spans.add(TextSpan(text: line, style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope')));
        spans.add(TextSpan(text: '\n')); // Add new line after each part
      }
    });

    if (spans.isNotEmpty && spans.last.text == '\n') {
      spans.removeLast(); // Remove the last new line to avoid extra spacing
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
}
