import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:studio_projects/adult_cpr.dart';
import 'package:studio_projects/recovery.dart';
import 'text_styles.dart';

class HeadInjuryPage extends StatelessWidget {
  const HeadInjuryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Head Injury',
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
              "Head injuries can vary from minor bumps and bruises to serious trauma that affects the brain. They can occur due to falls, car accidents, sports, or physical assaults. Symptoms may not appear until hours after the injury. It's important to assess head injuries quickly, as even minor ones can have serious effects. Severe head injuries can lead to conditions like concussion, skull fractures, or brain hemorrhages. In such cases, it's also assumed that the person may have neck and spinal injuries",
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
                      bulletPoint(context, 'Brief loss of consciousness or seizures'),
                      bulletPoint(context, 'Memory loss of the accident or preceding events'),
                      bulletPoint(context, 'Nausea and vomiting'),
                      bulletPoint(context, 'Bleeding from scalp, nose, or ears'),

                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Dizziness'),
                      bulletPoint(context, 'Pupils of unequal size and blurred vision'),
                      bulletPoint(context, 'Deformed skull'),
                      bulletPoint(context, 'Bruising around the eyes or behind the ears'),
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
                  numberedStep(context, 1, "Call emergency services immediately for severe head injuries",highlight: ['Examples:'] ,Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    2,
                    "Check the victim's breathing and airway, if they aren't breathing begin ",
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
                  ),                     const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Treat any severe bleeding by applying direct pressure on the wound using sterile gauze or clean cloth. Do not apply pressure on any area which feels soft, depressed, or has bony fragments\n\nFor any bleeding from the nose, do not stop blood flow or block the nostrils, simply wipe away any blood trickling down into the mouth. Advise the casualty to not blow their nose", Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "If the victim is conscious, instruct them to lie down and keep their head and neck still. Support the head by placing your hands on either side of the head, or by using rolled up cloth or towels and placing them on either side. Make sure the head is aligned with the neck and spine\n\nFor unconscious victims, support the head and neck in the position found using the same methods as above. Place them in the ",
                    Colors.black, highlight: ['conscious','unconscious'],
                    link: TextSpan(
                      text: 'Recovery Position',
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
                              builder: (context) => const RecoveryPage(),
                            ),
                          );
                        },
                    ),
                    additionalText: " unless there may be a neck, back, pelvic, or hip injury\n\nIf the victim begins vomiting, try and move the person's head, neck, and body as one unit onto their side to prevent any neck and spine movement",
                  ),
                  const SizedBox(height: 20.0),
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/head.png',
                        width: 270,
                        height: 150,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Head support',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),
                ],

              ),
            ),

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
                  numberedStep(context, 1, 'Do not move the person unnecessarily to prevent further injury', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not remove a helmet if the victim was wearing one", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Do not give the victim food or water as an anesthetic may be needed for surgery", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "Do not apply pressure to an area presumed to have a skull fracture", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, "Do not try and realign the head or neck if in an abnormal position", Colors.black),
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

  Widget numberedStep(BuildContext context, int number, String text, Color color,
      {List<String>? highlight, TextSpan? link, TextSpan? link2, String? additionalText}) {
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
                fontSize: 17.0,
                color: color,
                fontFamily: 'Manrope',
              ),
            ));
          }
          spans.add(TextSpan(
            text: phrase,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17.0,
              color: color,
              fontFamily: 'Manrope',
            ),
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

    // Add link2 after the additionalText
    if (link2 != null) {
      spans.add(link2);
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
                  fontSize: 17.0,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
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
