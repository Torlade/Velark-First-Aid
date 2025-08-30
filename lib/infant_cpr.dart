import 'package:flutter/material.dart';
import 'text_styles.dart';

class InfantCprPage extends StatelessWidget {
  const InfantCprPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Infant CPR',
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
                  'CPR involves chest compressions and rescue breaths to maintain circulation and oxygenation until help arrives\n\nInfant CPR is different from adult CPR and is done for victims less than 1 years of age. Check the "First Aid" step 3 for the chest compression procedure',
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
                  numberedStep(context, 1, 'Place the infant on a firm surface or the ground on their back. Tap the infants feet and shout "Are you OK?". If the infant is unresponsive and not breathing normally begin CPR\n\nPut a rolled up towel or padding underneath the infants shoulders if available', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Ask someone nearby to call emergency services and get an AED, or call them yourself preferably on speaker mode so you may continue CPR\n\n"
                      "If a mobile phone is unavailable and no person is nearby, perform 2 minutes of CPR then go for medical help, taking the infant with you if possible", Colors.black, highlight: ['Call emergency services if:']),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Chest compression steps:\n➊ Place 2 fingers in the center of the infant's chest just below the nipple line"
                      "\n➋ Push down hard and fast, to a depth of at least 1 ½ inches (4 cm) or 1/3 of the chest's depth and release, allowing the chest wall to recoil but not removing your fingers"
                      "\n➌ Continue at a rate of 2 compressions per second (100 - 120 chest compressions per minute). Say the numbers out loud to help you count and establish a rhythm", Colors.black, highlight: ['Chest compression steps:']),
                  const SizedBox(height: 20.0), // Small gap between steps
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/infantcpr.png',
                        width: 270,
                        height: 200,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Infant chest compression',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),

                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "If you are trained in giving rescue breaths, give 2 every 30 chest compressions:\n➊ Place one hand on the infant's forehead and gently tilt it back, lift their chin with 2 fingers of the other hand\n➋ Cover their mouth and nose tightly with your mouth to form a seal\n➌ "
                  "Give 2 rescue breaths, each lasting about a second and enough to make their chest visibly rise, use the air in your cheeks to deliver gentle puffs of air rather than deep breaths from your lungs\n➍ If the chest doesn't rise attempt the tilt-chin maneuver again and give another rescue breath. If there is still no chest rise then examine and remove any visible foreign matter inside the infant's mouth with your finger\n\n"
                  "If the infant begins vomiting during CPR roll them onto their side to allow the vomit to drain, then turn them back and continue CPR", Colors.black, highlight: ['rescue breaths']),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'If another person is available to perform CPR, give 1-2 breaths after every 15 compressions, swap with them every 2 minutes',Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, 'Continue chest compressions until:\n- An AED becomes available\n- The infant shows signs of regaining consciousness\n'
                      '- Medics have arrived\n- The infant begins breathing themselves', Colors.black, highlight: ['Continue chest compressions until:']),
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
                  numberedStep(context, 3, 'Do not perform CPR on an infant who is breathing, coughing, or moving normally', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, 'Do not use excessive force, be gentle with compressions and breaths to avoid injury', Colors.black),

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

}
