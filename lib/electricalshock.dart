import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:studio_projects/adult_cpr.dart';
import 'text_styles.dart';

class ElectricalshockPage extends StatelessWidget {
  const ElectricalshockPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Electrical Shock',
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
              "Electric shock occurs when a person comes into contact with an electrical source, causing electricity to flow through the body. This can result in burns, cardiac arrest, nerve damage, or even death. "
                  "The severity of injuries depends on the voltage, duration of contact, and the path of the current through the body. Electrical injuries can be due to lightning strikes, contact with power outlets, cords, wiring, or electrical appliances",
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
                      bulletPoint(context, 'Burns'),
                      bulletPoint(context, 'Loss of consciousness'),
                      bulletPoint(context, 'Heart attack or cardiac arrest'),
                      bulletPoint(context, 'Irregular heartbeat'),

                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Muscle spasms or seizures'),
                      bulletPoint(context, 'Confusion'),
                      bulletPoint(context, 'Difficulty breathing'),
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
                  numberedStep(context, 1, "Turn off the power source by unplugging the cord, turning off any circuit breakers, or removing the fuse\n\nIf you cannot do so, try and push the person away from the power source or move the power source away from the person using a non-conducting, dry object made of cardboard, rubber, plastic or wood (such as a wooden stick, broom, chair, rubber mat, etc.)" ,Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Call emergency services immediately", Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    3,
                    "Once the victim has been moved away from the electrical source, check his breathing and pulse\n\nIf either are absent begin ",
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
                  ),                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "For any burns, remove clothing around the area which comes off easily and rinse the burn with cool running water for 10 - 20 minutes until the pain lessens, then wrap with sterile bandages or clean cloth\n\nDo not cover with a blanket or towel as the fibers can stick to the burn", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, "If the victim shows signs of shock, take steps to prevent it:\nLay the victim down, raise their legs (unless a head, neck, back, or leg injury is suspected), cover the victim with clothes or a blanket",Colors.black),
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
                  numberedStep(context, 1, 'Do not go near any high voltage power lines until the power has been shut down, stay at least 20 feet (6 meters) away from sparking or jumping cables', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not apply ice, ointments, creams, medicines, fluffy cotton dressings, or adhesive bandages to any burns", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Do not move the victim after the power has been shut off unless there is an immediate danger present", Colors.black),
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
