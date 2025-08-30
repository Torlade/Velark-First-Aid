import 'package:flutter/material.dart';
import 'text_styles.dart';

class AmputationPage extends StatelessWidget {
  const AmputationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Amputation',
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
              'Amputation involves the removal of a limb or part of a limb, often due to a severe injury. This can cause severe blood loss'
                  ' and result in shock if not treated quickly. Management involves controlling the bleeding, preventing shock, and preserving the body part for surgical reattachment at a later time',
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
                      bulletPoint(context, 'Severe bleeding from the amputation site'),
                      bulletPoint(context, 'Bones, nerves, or blood vessels may be visible and exposed'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Signs of shock - pale, clammy skin, rapid heartbeat, weak pulse, dizziness and confusion'),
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
                  numberedStep(context, 1, 'Call emergency services immediately. Calm and reassure the victim that help is on the way', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Apply direct pressure over the wound using sterile gauze or a clean cloth\n\nFor partially amputated or severed parts, position the part in its normal position and bandage firmly', Colors.black,),
                  const SizedBox(height: 20.0), // Small gap between steps

                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/amp1.png',
                        width: 270,
                        height: 200,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Apply direct pressure',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),


                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Lie the victim down and elevate the limb with the amputation', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(
                    context,
                    4,
                    "If bleeding continues, try and locate the artery supplying the injured area and apply direct pressure by pinching it",
                    Colors.black,
                  ),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, 'If bleeding does not stop and all methods have failed, a tourniquet may be applied proximal to the amputation site as a last resort', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, 'Once the victim is stable, take steps to preserve the amputated body part:\n➊ Gently rinse the cut end of the amputated part if dirty, do not scrub\n➋ Place the body part in a clean plastic bag and seal it tightly or alternatively wrap it in a clean cloth\n➌ Place the wrapped or sealed body part in a plastic bag / container of ice or in a bag with cold water\n➍ Attach a written record of the current date and time to the bag. If unavailable, try to remember the time so you can notify the paramedics when they arrive\n\nIf unavailable, try and keep the body part away from any sources of heat and keep it cool', Colors.black, highlight: ['preserve']),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 7, 'Continue to calm the victim and take steps to prevent shock:\nLay the victim down, raise their legs (unless a head, neck, back, or leg injury is suspected), cover the victim with clothes or a blanket', Colors.black),
                  const SizedBox(height: 20.0), // Small gap between steps

                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/amp2.png',
                        width: 270,
                        height: 200,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Preserve body part',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),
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
                  numberedStep(context, 1, 'Do not place the amputated body part directly in ice as this can damage the tissues', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not allow the victim to eat or drink as an anesthetic may be needed later for surgery', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Do not scrub or use soap to clean the amputated body part', Colors.black),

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
