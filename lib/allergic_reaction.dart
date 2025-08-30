import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:studio_projects/adult_cpr.dart';
import 'text_styles.dart';

class AllergicReactionPage extends StatelessWidget {
  const AllergicReactionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Allergic Reaction',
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
              'An allergic reaction occurs when the immune system overreacts to a typically harmless substance (allergen) such as food, pollen, insect stings, or medications. Reactions can range from mild to severe, with anaphylaxis being a life-threatening form of an allergic reaction',
              style: TextStyles.body(context),
            ),
            const SizedBox(height: 20.0),
            TextStyles.subtitleContainer(context, 'Signs and Symptoms'),
            const SizedBox(height: 10.0),
            const Text(
              'Mild/Moderate Allergic Reaction',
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
                      bulletPoint(context, 'Skin rash or hives, red and itchy bumps on skin'),
                      bulletPoint(context, 'Itchy red eyes'),
                      bulletPoint(context, 'Nasal congestion'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Swelling of face, hands, feet'),
                      bulletPoint(context, 'Nausea and abdominal pain'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15.0),
            const Text(
              'Severe Reaction (Anaphylaxis)',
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
                      bulletPoint(context, 'Includes signs and symptoms mentioned above'),
                      bulletPoint(context, 'Swelling of tongue and throat'),
                      bulletPoint(context, 'Dizziness or fainting from drop in blood pressure'),
                      bulletPoint(context, 'Vomiting'),

                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Difficulty breathing, wheezing, and shortness of breath'),
                      bulletPoint(context, 'Rapid or weak pulse'),
                      bulletPoint(context, 'Signs of shock, loss of consciousness'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            TextStyles.aidsubtitleContainer(context, 'First Aid  🩹'),
            const SizedBox(height: 10.0),
            Container(
              padding: const EdgeInsets.all(14.5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFF8F),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  numberedStep(context, 1, 'If anaphylaxis is suspected, call emergency services immediately', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Remove the source of the allergic reaction, or move the victim away from it', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    3,
                    'Help the victim use their prescribed medication or epinephrine auto-injector such as EpiPen. If they are unable to administer their EpiPen, the steps are as follows\n\n'
                        'Administering an EpiPen: \n➊ Remove the EpiPen from its carrying container\n➋ Hold the auto-injector in your fist with the blue cap pointing upward, and the orange tip pointing downward\n➌ Remove the blue safety cap with your other hand pulling it upwards'
                        '\n➍ Place the auto-injector with its orange tip firmly against the middle of the outer thigh at a right angle (perpendicular to the thigh)\n➎ Hold the auto-injector firmly in place until a click sound is heard then count 3 seconds (it may be used through light clothing)'
                        '\n➏ Remove the auto-injector straight out of the thigh; if the needle is still visible do not attempt to re-use it\n➐ Massage the injection site for 10 seconds\n➑ After 5 minutes if symptoms persist or recur, administer a second EpiPen',
                     Colors.black, highlight: ['Administering an EpiPen:'],
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "Help the victim sit up to relieve any breathing difficulties. If the victim is feeling faint or dizzy, lie them on their back and raise their legs (above the level of the chest) unless this causes discomfort or breathing difficulties",
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Loosen any tight clothing', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    6,
                    'Take steps to prevent shock:\nLay the victim down, raise their legs, cover the victim with clothes or a blanket\n\nIf the victim stops breathing or loses their pulse, begin ',
                    Colors.black,
                    link: TextSpan(
                      text: 'CPR' ,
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
                              builder: (context) => AdultCprPage(),
                            ),
                          );
                        },
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  // Images for EpiPen and Thigh side by side with rounded corners
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // EpiPen (1) Image and Text
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'assets/epipen(1).png',
                              width: 140,
                              height: 140,
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Center(
                            child: Text(
                              'An Epipen\n',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Manrope',
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 20.0),
                      // EpiPen Thigh Image and Text
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(11.5),
                            child: Image.asset(
                              'assets/epipen_thigh.png',
                              width: 139,
                              height: 140,
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Center(
                            child: Text(
                              'Site of\n administration',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Manrope',
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ],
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
                color: const Color(0xFFFFADAD),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  numberedStep(
                    context,
                    1,
                    'Do not give oral medications if swallowing is difficult, this can cause choking or worsen breathing difficulties',
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0),
                  numberedStep(
                    context,
                    2,
                    'Do not delay medical help, immediate medical attention is crucial especially in cases of anaphylaxis',
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0),
                  numberedStep(
                    context,
                    3,
                    'Do not administer the auto-injector on any other part of the body except the outer thigh. If administered accidentally seek medical attention',
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0),
                  numberedStep(
                    context,
                    4,
                    'Do not administer the same auto-injector twice, even if the needle is still visible after use',
                    Colors.black,
                  ),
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
      Color color, {List<String>? highlight, TextSpan? link}) {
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

