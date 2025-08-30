import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';
import 'adult_cpr.dart';

class ChokingAdultPage extends StatelessWidget {
  const ChokingAdultPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Choking Adult',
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
              'Choking occurs when an object becomes lodged in the throat or windpipe, blocking airflow. In adults, choking is often caused by food (especially when eating too fast, eating while talking / laughing, or running) or other foreign objects. Immediate action is crucial as choking can lead to unconsciousness or even death if the airway is not cleared quickly',
              style: TextStyles.body(context),
            ),
            const SizedBox(height: 20.0),
            TextStyles.subtitleContainer(context, 'Signs and Symptoms'),
            const SizedBox(height: 10.0),
            const Text(
              'Mild Obstruction:',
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
                      bulletPoint(context, 'Coughing'),
                      bulletPoint(context, 'Able to speak and breathe'),
                      bulletPoint(context, 'Normal or reddish skin color'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10.0),
            const Text(
              'Severe Obstruction:',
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
                      bulletPoint(context, 'Little or no coughing'),
                      bulletPoint(context, 'Unable to speak or breathe'),
                      bulletPoint(context, 'No noise / high pitched noise when inhaling'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Blue / Grey skin color'),
                      bulletPoint(context, 'Dizziness or loss of consciousness'),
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
                  numberedStep(context, 1, 'Ask the victim "Are you choking?". If the victim is coughing, breathing, and able to speak it is a mild obstruction\n\nEncourage the victim to keep coughing to try and dislodge the object', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "If the victim cannot cough, breathe, and speak it is a severe obstruction\n\nIf there is another person nearby ask them to call emergency services while you begin first aid. If you are the only rescuer give a few back blows and abdominal thrusts before calling emergency services", Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Back blow steps:\n➊ Stand behind the victim, wrapping one arm around the victim's upper body to support them\n➋ Lean the victim forward until their chest is parallel to the ground"
                      "\n➌ Use the heel of the other hand to deliver firm blows between the shoulder blades\n"
                      "➍ Give 5 back blows until the object is dislodged or the victim becomes unconscious"
                      ,Colors.black, highlight: ['Back blow steps:']),
                  const SizedBox(height: 20.0), // Small gap between steps

                  Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    'assets/back.png',
                    width: 180,
                    height: 180,
                  ),
                ),
              ),
              const SizedBox(height: 10.0), // Small gap between image and text
              const Center(
                child: Text('Back blow',
                  style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                ),),

                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "Abdominal thrust (Heimlich maneuver) steps:\n➊ Stand behind the victim and wrap your arms around their abdomen\n➋ Form a fist with one hand, placing it just over their belly button (thumb side in) and grasp the fist tightly with the other hand\n➌ "
                      "Give a quick, forceful thrust upward and inward into the abdomen with your fist\n➍ Continue until the object is dislodged or the victim becomes unconscious\n\nFor obese, pregnant, or individuals larger than you, position your fist over the lower half of their breastbone, below the nipple line to perform chest thrusts instead", highlight:['Abdominal thrust (Heimlich maneuver) steps:'],Colors.black),
                  const SizedBox(height: 20.0), // Small gap between steps

                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/heim.png',
                        width: 180,
                        height: 180,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Heimlich maneuver',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),

                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Continue performing a cycle of 5 back blows and 5 abdominal thrusts, or you may continue doing only abdominal thrusts',Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    6,
                    "If the victim becomes unconscious begin ",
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
                    additionalText: " until help arrives\n\nIf the food or foreign object is visible in the mouth try and use your finger to sweep it out",
                  ),                ],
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
                  numberedStep(context, 1, 'Do not perform any actions on a victim who is coughing, breathing, or able to speak. Only act if their condition worsens', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not perform blind finger sweeps, reaching into the mouth to remove the object can push it further down", Colors.black),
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
