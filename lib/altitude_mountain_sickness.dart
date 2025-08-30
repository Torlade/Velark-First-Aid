import 'package:flutter/material.dart';
import 'text_styles.dart';

class AltitudeMountainSicknessPage extends StatelessWidget {
  const AltitudeMountainSicknessPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Altitude/Mountain Sickness',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
              'Altitude sickness, with its mildest form being acute mountain sickness (AMS), occurs when a person ascends to high altitudes too quickly, usually above 8,000 feet (2,500 meters). The lower oxygen levels at these heights can cause a range of symptoms. In severe cases, it can lead to dangerous conditions like high-altitude pulmonary edema (HAPE), where fluid builds up in the lungs, or high-altitude cerebral edema (HACE), which is swelling of the brain due to fluid',
              style: TextStyles.body(context),
            ),
            const SizedBox(height: 20.0),
            TextStyles.subtitleContainer(context, 'Signs and Symptoms'),
            const SizedBox(height: 10.0),
            const Text(
              'Mild Symptoms - Acute Mountain Sickness',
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
                      bulletPoint(context, 'Headache and nausea'),
                      bulletPoint(context, 'Difficulty sleeping'),
                      bulletPoint(context, '"Pins and needles" sensation on arms, hands, legs, or feet'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Rapid pulse'),
                      bulletPoint(context, 'Shortness of breath'),
                      bulletPoint(context, 'Loss of appetite and vomiting'),

                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15.0), // Add space before the new subtitle
            const Text(
              'Severe Symptoms - HAPE / HACE',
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
                      bulletPoint(context, 'Shortness of breath even at rest'),
                      bulletPoint(context, 'Cyanosis - blue or grey appearance of skin, especially fingertips and lips'),
                      bulletPoint(context, 'Persistent coughing, possibly with blood'),
                      bulletPoint(context, 'Increased heart and breathing rate'),

                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Pain or tightness in chest'),
                      bulletPoint(context, 'Loss of coordination, difficulty walking straight'),
                      bulletPoint(context, 'Altered mental status or confusion'),
                      bulletPoint(context, 'Coma'),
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
                  numberedStep(context, 1, 'Cease all physical activities and halt ascent, allow the victim to rest and avoid any physical exertion (This may be sufficient in mild cases)', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'If symptoms do not improve, descend by at least 300 meters (980 ft) to 1000 meters (3,280 ft) until symptoms improve', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    3, 'Provide supplemental low-flow oxygen if available to the victim, 1-2 L/min by nasal cannula.\nFor (HAPE/HACE) - administer at 4-6 L/min',
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4, "Medications:\n""- Mild AMS:\nAcetazolamide, 125 - 250 mg orally twice a day\n- Moderate/Severe AMS: Azetazolamide, 250 mg orally twice a day"
                      "\n\n- HACE:\nDexamethasone, 8 mg orally / IM / IV then 4 mg every 6 hours\n- HAPE:\nNifedipine, 30 mg orally extended release every 12 hours"
                    ,emphasize: 'Medications:',
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Portable hyperbaric chambers (Gamow Bag, a common brand) can be used if available when descent is difficult or impossible, for victims suffering from HACE or HAPE\n\nThis is an inflatable cylindrical pressure bag with space for 1 person which creates an oxygen environment similar to that of a lower altitude level', Colors.black),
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
                  numberedStep(context, 1, 'Do not rely solely on medication, they are not a substitute for descent and proper acclimatization', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not ascend further, if symptoms are present, stop ascent and consider descending', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Do not ignore signs and symptoms, even mild cases can worsen rapidly and lead to serious conditions', Colors.black),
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
