import 'package:flutter/material.dart';
import 'text_styles.dart';

class MinorBurnPage extends StatelessWidget {
  const MinorBurnPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
          title: Text(
            'Minor Burn',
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
              'First-degree, or superficial burns, are the mildest type of burns, affecting only the outer layer of the skin (epidermis). They are often caused by brief contact with hot surfaces, scalding water, or sun exposure. Although they can be painful, first-degree burns usually heal on their own without medical treatment and rarely cause lasting damage or scarring',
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
                      bulletPoint(context, 'Dry and red / pink skin'),
                      bulletPoint(context, 'Localized pain and tenderness'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Mild swelling'),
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
                  numberedStep(context, 1, 'Run cool (but not cold) water over the burn for at least 10 to 30 minutes\n\nAlternatively '
                      'you may also immerse the burn in cool water or use a cold pack / compress', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'A lotion or moisturizer may also be applied to the burn. Aloe vera gel is also suitable', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    3, 'Cover the burn with a dry, non-fluffy sterile dressing or bandage',
                    Colors.black,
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
                  numberedStep(context, 1, 'Do not use ice or iced water on the burn', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not breathe, cough, or blow on the burn', Colors.black),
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

  Widget numberedStep(BuildContext context, int number, String text, Color color, {String emphasize = ''}) {
    List<TextSpan> spans = [];

    if (emphasize.isNotEmpty && text.contains(emphasize)) {
      int startIndex = text.indexOf(emphasize);
      int endIndex = startIndex + emphasize.length;

      spans.add(TextSpan(
        text: text.substring(0, startIndex),
        style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope'),
      ));

      spans.add(TextSpan(
        text: emphasize,
        style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope', fontWeight: FontWeight.bold),
      ));

      spans.add(TextSpan(
        text: text.substring(endIndex),
        style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope'),
      ));
    } else {
      spans = [TextSpan(text: text, style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope'))];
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
