import 'package:flutter/material.dart';
import 'text_styles.dart';

class NoseBleedPage extends StatelessWidget {
  const NoseBleedPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Nose Bleed',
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
              'A nosebleed, or epistaxis, is a common occurrence where blood vessels in the nose rupture, causing bleeding from the nostrils. Common causes include nose injuries, excessive nose picking, sneezing, and taking anti-clotting or blood thinner medications. A nose bleed may also start for no apparent reason.'
                  ' While most nosebleeds are minor and can be managed at home, severe or frequent nosebleeds may require medical attention',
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
                      bulletPoint(context, 'Mild or severe bleeding from one or both nostrils'),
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
                  numberedStep(context, 1, 'Ask the victim to sit down and tilt their head forward, breathing from their mouth', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Ask the victim to pinch the soft part of their nose continuously for 10 minutes. Provide them with a tissue or cloth to clean any dribbling blood', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "If the bleeding still hasn't stopped, ask the victim to pinch their nose again for another 10 minutes", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "A cold compress or ice pack may also be applied on the nose if available to help stop the bleeding",
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Once the bleeding has stopped, ask the victim to rest and avoid picking or blowing / sneezing through their nose for several hours, preferably for the entire day', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, 'Call emergency services if:\n'
                      '- The bleeding has not stopped for 20 minutes\n- The nose bleeding occurred after a head injury (light, yellow colored fluid may indicate a skull injury)\n- The bleeding is severe ', Colors.black, boldText: true),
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
                  numberedStep(context, 1, 'Do not tilt the head back, this can cause blood to run down the throat and lead to choking or vomiting', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not stuff the nose with cotton balls or tissues as this can cause irritation and worsen bleeding', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Do not swallow any blood that enters the throat, try and spit it out', Colors.black),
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
            style: TextStyle(fontSize: 16.0, fontFamily: 'Manrope'),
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

  Widget numberedStep(BuildContext context, int number, String text, Color color, {bool boldText = false}) {
    List<TextSpan> spans = [];

    if (boldText) {
      spans.add(TextSpan(
        text: 'Call emergency services if:\n',
        style: TextStyle(fontWeight: FontWeight.bold, color: color, fontFamily: 'Manrope', fontSize: 17.0),
      ));
      spans.add(TextSpan(
        text: text.replaceFirst('Call emergency services if:\n', ''),
        style: TextStyle(color: color, fontFamily: 'Manrope', fontSize: 17.0),
      ));
    } else {
      spans.add(TextSpan(
        text: text,
        style: TextStyle(color: color, fontFamily: 'Manrope', fontSize: 17.0),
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
                style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.bold, color: color, fontFamily: 'Manrope'),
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
