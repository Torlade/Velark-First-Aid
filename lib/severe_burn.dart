import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';
import 'adult_cpr.dart';

class SevereBurnPage extends StatelessWidget {
  const SevereBurnPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
          title: Text(
            'Severe Burn',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          surfaceTintColor: Colors.white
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
              'Severe burns include second-degree burns (partial thickness) and third-degree burns (full thickness). '
                  'Second-degree burns affect both the outer layer (epidermis) and the underlying layer (dermis) of the skin, while third-degree burns extend into deeper tissues and may damage muscles and tendons',
              style: TextStyles.body(context),
            ),
            const SizedBox(height: 20.0),
            TextStyles.subtitleContainer(context, 'Signs and Symptoms'),
            const SizedBox(height: 10.0),
            const Text(
              'Partial thickness (2nd degree)',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10.0),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Red and blistered skin'),
                      bulletPoint(context, 'Moderate to severe swelling'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'May appear wet or shiny'),
                      bulletPoint(context, 'Intense pain'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15.0), // Add space before the new subtitle
            const Text(
              'Full Thickness (3rd degree)',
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
                      bulletPoint(context, 'White, charred, or leathery skin'),
                      bulletPoint(context, 'Little or no pain'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Severe swelling'),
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
                  numberedStep(context, 1, 'Call emergency services or seek medical attention for:\n- Second-degree burns more than 2 to 3 inches wide (palm width)'
                      '\n- 2nd degree burns on the face, hands, feet, groin, buttocks, or major joint\n- 3rd degree burns\n- The burn was caused by chemicals or electricity', highlight:['Call emergency services or seek medical attention for:'] , Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Make sure the source of heat has been extinguished or the victim has been removed from it\n\nIf the victim is on fire ask them to stop, drop and roll on the ground', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    3,
                    "If the victim is unresponsive or isn't breathing begin ",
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

                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4, "Rinse the burn with cool running water for at least 10 minutes. Make sure you don't overcool the victim as it may cause hypothermia (low body temperature)",
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Remove any tight clothing, belts, or jewellery near the burn area. Do not remove anything which is stuck to the victim', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, 'Cover the burn area loosely with sterile non-fluffy dressings or clean cloth. A cotton sheet or plastic wrap is also suitable if the burn area is large', Colors.black),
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
                  numberedStep(context, 1, 'Do not apply ice or cold water directly to the burn as it can cause further tissue damage', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not use creams, butter, or ointments on severe burns', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Do not pop or break any blisters which have formed', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Do not remove any clothing which has stuck to the victim', Colors.black),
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
