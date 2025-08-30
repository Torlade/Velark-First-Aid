import 'package:flutter/material.dart';
import 'text_styles.dart';

class AbdominalInjuriesPage extends StatelessWidget {
  const AbdominalInjuriesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Abdominal Injuries',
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
              'Abdominal injuries or wounds can occur due to blunt (vehicle crash, fall) or penetrating trauma (stab wound, gunshot). '
                  'These injuries can be life-threatening due to the risk of damage to internal organs, leading to internal bleeding, infection, or other complications',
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
                      bulletPoint(context, 'Severe pain in the abdomen'),
                      bulletPoint(context, 'External bleeding from an open abdominal wound'),
                      bulletPoint(context, 'Tenderness/rigidness when touching the abdomen'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Nausea and vomiting'),
                      bulletPoint(context, 'Signs of shock - rapid heartbeat, weak pulse, dizziness, pale skin'),
                      bulletPoint(context, 'Protruding organs (commonly intestines)'),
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
                  numberedStep(context, 1, 'Call emergency services immediately', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Position the victim lying flat on their back, bending their knees slightly (unless this causes pain to them)', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Remove / unbutton any clothing around the wound if possible, loosen any clothing around the neck', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "If organs aren't protruding:\nApply a dressing (sterile gauze / clean cloth) to the wound and bandage to control bleeding, avoid applying direct pressure on the wound\n\n"
                        "If organs are protruding:\nCover area with a moist, sterile, non-sticky dressing (or wet clean cloth) and bandage loosely or cover with plastic wrap / cling film. Avoid direct pressure on the wound",
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Take steps to prevent shock:\nLay the victim down, raise their legs (unless a head, neck, back, or leg injury is suspected), cover the victim with clothes or a blanket', Colors.black,),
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
                  numberedStep(context, 1, 'Do not attempt to push any organs back into the body', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not apply direct pressure on severe abdominal wounds or protruding organs', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Do not give food or drink to the victim', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, 'Do not remove impaled objects, this could worsen the bleeding and cause further injury', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Do not move the person excessively unless necessary, as this can worsen internal injuries', Colors.black),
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

    if (text.contains("If organs aren't protruding:")) {
      spans = [
        TextSpan(
            text: "If organs aren't protruding: ",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0, color: color, fontFamily: 'Manrope')),
        TextSpan(
            text: text.split("If organs aren't protruding:")[1].split("If organs are protruding:")[0],
            style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope')),
        TextSpan(
            text: "If organs are protruding: ",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0, color: color, fontFamily: 'Manrope')),
        TextSpan(text: text.split("If organs are protruding:")[1], style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope')),
      ];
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
