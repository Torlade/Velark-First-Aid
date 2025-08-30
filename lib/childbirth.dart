import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'text_styles.dart';

class ChildbirthPage extends StatelessWidget {
  const ChildbirthPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Emergency Childbirth',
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
              "An emergency childbirth occurs when labor progresses quickly, and there isn't enough time to reach a hospital or when medical help is unavailable. "
                  "While childbirth is a natural process, managing it safely in an emergency situation requires calmness and attention to the well-being of both mother and baby",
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
                      bulletPoint(context, 'Frequent contractions occurring every 2–3 minutes'),
                      bulletPoint(context, 'Mother feeling an urge to push'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Water breaking - flow of fluid from vagina'),
                      bulletPoint(context, "Baby's head visible in vagina"),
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
                  numberedStep(context, 1, "Call emergency services immediately" ,Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Place clean sheets, towels, or blankets on a flat surface like the floor or a bed for the mother to lie on", Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Ensure the mother is lying down on her back with her knees bent, feet flat, head supported or whatever position she finds most comfortable (In the first phase of childbirth she may prefer standing or walking around). Ask the mother to remove any pants or clothing which would interfere with the birth\n\nPlace a cover over the mother's lower body for privacy, check under the covers once in a while to check on the progress of the delivery", Colors.black,),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, "Encourage the mother to push with the contractions and breathe deeply in between contractions", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 5, "Place your hands gently beneath the baby’s head to support it as it emerges. Allow the head to rotate naturally as the baby turns to align with the shoulders. Do not pull the baby", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 6, "Receive the baby with a towel and gently pat them dry. Hold the baby with the head lower than the body to help with drainage\n\nIf the baby does not cry, use your fingers to gently clear the airway by wiping the nose and mouth. If the baby still isn’t breathing, start infant CPR", Colors.black),
                  const SizedBox(height: 20.0), // Small gap between steps
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/drain.png',
                        width: 270,
                        height: 200,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0), // Small gap between image and text
                  const Center(
                    child: Text('Fluid drainage',
                      style: TextStyle(fontSize: 16, fontFamily: 'Manrope',fontWeight: FontWeight.bold),
                    ),),

                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 7, "Wrap the baby in a towel or sheet and place them on the mother's chest or abdomen\n\nIf the umbilical cord is still pulsating place the infant at the level of the vagina", Colors.black),
                  const SizedBox(height: 4.0),
                  numberedStep(context, 8, "Once the cord has stopped pulsating you may cut it by first tying it using clean shoelaces or string (first one 2 inches from baby's belly, second one 4 inches from it) before cutting it in between using clean scissors", Colors.black),
// Small gap between steps
                  numberedStep(context, 9, "After the baby is born, the placenta (round, disc like structure which umbilical cord attaches to) will naturally deliver in 5–30 minutes. Do not cut or pull on the umbilical cord to speed this process", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 10, "There may be bleeding from the vagina after the placenta delivery, this is a normal process\n\nFirmly massage the uterus (lower abdomen - area above the vagina) every few minutes to stop the bleeding", Colors.black),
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
                  numberedStep(context, 1, 'Do not pull the baby or any of its body parts', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, "Do not pull or cut the umbilical cord even after the placenta is delivered", Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Do not give the mother anything to eat, only sips of water if she needs it", Colors.black),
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
