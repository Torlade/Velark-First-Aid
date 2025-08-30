import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';

class ChildCprPage extends StatelessWidget {
  const ChildCprPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Child CPR',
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
              'Cardiopulmonary resuscitation (CPR) is an emergency procedure for cardiac arrest, when the heart stops beating. Immediate CPR greatly increases chances of survival. Causes of cardiac arrest include heart attacks, drowning, trauma, drug overdose, electric shocks, or suffocation. '
                  'CPR involves chest compressions and rescue breaths to maintain circulation and oxygenation until help arrives\n\nChild CPR is slightly different from adult CPR and is done for victims in the age range of 1 year old -> onset of puberty (9 - 14 years old). Check the "First Aid" step 3 for the chest compression procedure',
              style: TextStyles.body(context),
            ),
            Text(
                '\nNote:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text("An AED (Automated external defibrillator) is a portable electrical device usually available in public spaces which can help "
                "save victims from a cardiac arrest or heart attack by delivering a shock to re-establish a normal heart beat. The device is user-friendly and contains instructions. Use pediatric paddles or settings if available",
              style: TextStyles.body(context),
            ),
            const SizedBox(height: 20.0),
            TextStyles.subtitleContainer(context, 'Signs and Symptoms'),
            const SizedBox(height: 10.0),
            const Text(
              'When there is:',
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
                      bulletPoint(context, 'Unconscious and unresponsive'),
                      bulletPoint(context, 'No breathing'),
                      bulletPoint(context, 'Agonal breathing (irregular gasping breaths)'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'No detectable pulse'),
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
                  numberedStep(context, 1, 'Place the child on a firm surface or the ground on their back. Tap the victim gently and shout "Are you OK?". If the victim is unresponsive and not breathing normally begin CPR', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Ask someone nearby to call emergency services and get an AED, or call them yourself preferably on speaker mode so you may continue CPR\n\n"
                      "If a mobile phone is unavailable and no person is nearby, perform 2 minutes of CPR then go for medical help, taking the child with you if possible", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Chest compression steps:\n➊ Kneel beside the victim parallel to their chest\n➋ Place the heel of one hand on the center of the victim's chest just below the nipple line"
                      "\n➌ Push down hard and fast, to a depth of at least 2 inches (5 cm) and release, allowing the chest wall to recoil but not removing your hands. Make sure your elbow is locked and straight"
                      "\n➍ Continue at a rate of 2 compressions per second (100 - 120 chest compressions per minute). Say the numbers out loud to help you count and establish a rhythm\n\nIf the child is large or your hands are small you may use both hands as in adult CPR", Colors.black, highlight: ['Chest compression steps:']),
                  const SizedBox(height: 20.0), // Small gap between steps
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/childcpr.png',
                        width: 270,
                        height: 200,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Child chest compression',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),

                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "If you are trained in giving rescue breaths, give 2 every 30 chest compressions:\n➊ Place one hand on the victim's forehead and gently tilt it back, lift their chin with 2 fingers of the other hand\n➋ Cover their mouth tightly with your mouth to form a seal and pinch their nose\n➌ "
                  "Give 2 rescue breaths, each lasting about a second and enough to make their chest visibly rise\n➍ If the chest doesn't rise attempt the tilt-chin maneuver again and give another rescue breath. If there is no visible rise or movement / breathing then resume chest compressions \n\n"
                  "If the victim begins vomiting during CPR roll them onto their side to allow the vomit to drain, then turn them back and continue CPR", Colors.black, highlight: ['rescue breaths']),
                  const SizedBox(height: 20.0), // Small gap between steps
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/breath.png',
                        width: 270,
                        height: 200,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Rescue breath',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),

                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'If another person is available, swap with them every 2 minutes to prevent yourself from tiring out and ensuring continuous, high quality compressions', highlight: ['For pneumothorax'],Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, 'Continue chest compressions until:\n- An AED becomes available\n- The victim shows signs of regaining consciousness\n'
                      '- Medics have arrived\n- The victim begins breathing themselves', Colors.black, highlight: ['Continue chest compressions until:']),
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
                  numberedStep(context, 1, 'Do not panic and stay calm', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not give up or think you are unqualified, CPR can save a person's life and is a relatively simple procedure", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Do not perform CPR on a person who is breathing, coughing, or moving normally', Colors.black),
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
