import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:studio_projects/adult_cpr.dart';
import 'text_styles.dart';

class InsectPage extends StatelessWidget {
  const InsectPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Insect Bite / Sting',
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
              "Insect bites or stings normally arise from bees / wasps / hornets, ants, spiders, scorpions, or centipedes. These bites can cause a variety of reactions, from mild irritation to severe allergic responses. "
                  "While most bites result in temporary discomfort, some can lead to more serious conditions, particularly if the person is allergic to the insect’s venom or if the bite becomes infected",
              style: TextStyles.body(context),
            ),
            const SizedBox(height: 20.0),
            TextStyles.subtitleContainer(context, 'Signs and Symptoms'),
            const SizedBox(height: 10.0),
            const Text(
              'Mild Symptoms',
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
                      bulletPoint(context, 'Pain and redness at sting site'),
                      bulletPoint(context, 'Swelling'),
                      bulletPoint(context, 'Itching'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15.0), // Add space before the new subtitle
            const Text(
              'Severe Symptoms - Anaphylactic shock',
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
                      bulletPoint(context, 'Signs and symptoms above'),
                      bulletPoint(context, 'Swelling of tongue, throat, eyelids, lips'),
                      bulletPoint(context, 'Nausea and vomiting'),

                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Breathing difficulty'),
                      bulletPoint(context, 'Generalized itching and rash'),
                      bulletPoint(context, 'Fever and high temperature'),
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
                  numberedStep(context, 1, "Call emergency services immediately for severe symptoms" ,Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "If there is a stinger embedded in the skin, scrape it off sideways using the edge of a hard, flat object like a bank card or the edge of your fingernail. Do not use tweezers\n\nFor stings in the mouth or throat, give the victim ice cubes to suck on or cold water to sip. Call emergency services if swelling occurs", Colors.black,),
                  const SizedBox(height: 7.0), // Small gap between steps
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/insect.png',
                        width: 270,
                        height: 200,
                      ),
                    ),
                  ),
                  const SizedBox(height: 0.5), // Small gap between image and text
                  const Center(
                    child: Text('Scraping off the stinger',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),
                  // Small gap between steps
                  const SizedBox(height: 4.0), // Small gap between steps

                  numberedStep(context, 3, "Wash the wound gently with water and soap", Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "Raise the affected body part if possible. Apply an ice pack or ice wrapped in a towel / cloth to the area to reduce swelling for 10 minutes on and off\n\nFor itching, calamine lotion, baking soda paste (baking soda + water), or a hydrocortisone cream may be used", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, "Try and identify or take a picture of the insect and notify healthcare workers of this information once they arrive", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    6,
                    "If the victim stops breathing begin ",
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
                  ),                   ],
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
                  numberedStep(context, 1, 'Do not scratch or irritate the sting or bite as this can increase chances of infection', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not use tweezers to remove any stingers as this can compress the stinger and cause more venom to enter the wound", Colors.black),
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
