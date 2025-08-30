import 'package:flutter/material.dart';
import 'text_styles.dart';

class SevereBleedingPage extends StatelessWidget {
  const SevereBleedingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Severe Bleeding',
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
              'Severe bleeding involves significant blood loss from deep wounds, major trauma, or internal injuries. Immediate and proper first aid is critical to control bleeding and prevent shock',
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
                      bulletPoint(context, 'Heavy blood flow, rapid or spurting blood especially from arteries'),
                      bulletPoint(context, 'Signs of shock - pale, clammy skin, rapid heartbeat, weak pulse, dizziness, and confusion'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Deep lacerations or puncture wounds that penetrate deeply into tissues'),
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
                  numberedStep(context, 1, 'Get someone nearby to call emergency services immediately, or do it yourself', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Wash your hands and wear sterile gloves if available', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Lay the victim down and elevate the bleeding site above the level of the heart', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "Remove any visible and loose debris or dirt from the wound\n\nDo not remove any impaled or lodged objects (If present, apply pressure on either side of the bleeding site, place padding on either side of the object, bandage over the area without pressing on the object)",
                    Colors.black,
                  ),
                  const SizedBox(height: 20.0), // Small gap between steps
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // EpiPen (1) Image and Text
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'assets/imbed1.png',
                              width: 140,
                              height: 140,
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Center(
                            child: Text(
                              'Place\npadding',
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
                              'assets/imbed2.png',
                              width: 139,
                              height: 140,
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Center(
                            child: Text(
                              'Bandage over\nobject',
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
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'Apply direct pressure over the bleeding site using a sterile dressing or clean, non-fluffy cloth\n\nIf unavailable, get the victim to apply pressure to the site using their own hand. If they are unable to do so use your own hands', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, 'Continue applying pressure until the bleeding stops (do not peek / check to confirm), then tightly wrap with sterile bandages or clean cloth', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 7, 'If blood seeps through the bandage, do not remove it. Apply another cloth or bandage over the first one', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 8, "Take steps to prevent shock:\nLay the victim down, raise their legs (unless a head, neck, back, or leg injury is suspected), cover the victim with clothes or a blanket", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 9, "Check blood circulation beyond the bandage every 10 minutes, noticing the skin color and temperature in comparison to the opposite side. If the skin appears pale or blue, loosen the bandage slightly", Colors.black),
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
                  numberedStep(context, 1, 'Do not remove embedded or impaled objects, leave any objects in place to prevent further damage', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not apply direct pressure on eye or head injuries, this can cause further harm', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Do not use a tourniquet (unless trained). Improper use can cause tissue damage and must only be used as a last resort', Colors.black),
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
              child: Text(
                text,
                style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget numberedStepWithBracket(BuildContext context, int number, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$number) ',
            style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.bold, color: color),
          ),
          const SizedBox(width: 4.0), // Space between number and text
          Expanded(
            child: Baseline(
              baseline: 26.5,
              baselineType: TextBaseline.alphabetic,
              child: Text(
                text,
                style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
