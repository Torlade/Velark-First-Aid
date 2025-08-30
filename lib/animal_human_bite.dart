import 'package:flutter/material.dart';
import 'text_styles.dart';

class AnimalHumanBitePage extends StatelessWidget {
  const AnimalHumanBitePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7EDEE),
      appBar: AppBar(
        title: Text(
          'Animal / Human Bite',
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
            RichText(
              text: TextSpan(
                style: TextStyles.body(context),
                children: [
                  TextSpan(
                    text:
                    'Bites from animals or humans can introduce bacteria into the wound, leading to infection. Immediate and proper care is crucial to prevent complications such as infections, rabies, and tetanus. '
                        'Animal bites, particularly from dogs, cats, or wild animals, and human bites, especially from children or in violent encounters, need prompt attention\n\n',
                  ),
                  TextSpan(
                    text: 'Note: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                    '\nRabies is an uncommon but lethal viral infection of the nervous system, leading to serious symptoms and death if left untreated. Common animals which carry the virus include dogs, bats, skunks, foxes, coyotes, and mongooses.'
                        ' Infected animals display the following signs: drooling/foaming at the mouth, acting aggressive or bizarre, self biting/mutilation, change in behaviour, hyperactivity',
                  ),
                ],
              ),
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
                      bulletPoint(context, 'Redness/Swelling around the bite area'),
                      bulletPoint(context, 'Pus or fluid oozing from the wound'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bulletPoint(context, 'Warmth at site of bite'),
                      bulletPoint(context, 'Bleeding from wound'),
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
                  numberedStep(context, 1, 'Ensure the area is safe to approach, identify the animal if possible but do not attempt to confront or trap it', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Wash your hands with soap and water, wear sterile gloves if available', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, 'Minor wounds:\nWash the wound with running water and soap for 5 minutes, gently pat dry, apply an antiseptic ointment (Iodine, hydrogen peroxide, chlorhexidine) to the wound if available and cover with a sterile bandage\n\n'
                      'Deep puncture wounds with bleeding:\nApply direct pressure over the wound with sterile gauze or a dry clean cloth, elevate the wound above the level of the heart', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 4, 'Call emergency services if:\n- The bleeding cannot be controlled\n- There is a risk of rabies\n- The bite is on the head, neck, face, feet, or hands\n- The victim has not had a tetanus shot in the last 5 years'
                      '\n- There may still be objects such as teeth, hair, or dirt in the wound\n- Redness, swelling, or pus is present in the wound\n- The wound is large or deep\n- The victim is a baby or child'
                      '\n- The victim develops signs and symptoms of shock', Colors.black),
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
                  numberedStep(context, 1, 'Do not close the wound with glue or tape, this traps bacteria inside the wound', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 2, 'Do not ignore minor bites, even small bites can lead to serious infections, continuously monitor the victim for signs of infection', Colors.black),
                  const SizedBox(height: 4.0), // Small gap between steps
                  numberedStep(context, 3, "Do not irrigate/wash deep wounds, surface cleaning is acceptable but ensure water doesn't enter the wound", Colors.black),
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
    List<TextSpan> spans = [];

    // Handling specific bold phrases within the text
    Map<String, TextStyle> boldPhrases = {
      "Minor wounds:": TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0, color: color, fontFamily: 'Manrope'),
      "Deep puncture wounds with bleeding:": TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0, color: color, fontFamily: 'Manrope'),
      "Call emergency services if:": TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0, color: color, fontFamily: 'Manrope'),
    };

    text.split('\n').forEach((line) {
      boldPhrases.forEach((phrase, style) {
        if (line.startsWith(phrase)) {
          spans.add(TextSpan(text: phrase, style: style));
          spans.add(TextSpan(text: line.substring(phrase.length), style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope')));
          spans.add(TextSpan(text: '\n')); // Add new line after each part
        }
      });
      if (!line.contains(RegExp(r'Minor wounds:|Deep puncture wounds with bleeding:|Call emergency services if:'))) {
        spans.add(TextSpan(text: line, style: TextStyle(fontSize: 17.0, color: color, fontFamily: 'Manrope')));
        spans.add(TextSpan(text: '\n')); // Add new line after each part
      }
    });

    if (spans.isNotEmpty && spans.last.text == '\n') {
      spans.removeLast(); // Remove the last new line to avoid extra spacing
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
