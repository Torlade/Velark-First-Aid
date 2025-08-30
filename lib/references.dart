import 'package:flutter/material.dart';

class ReferencesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFffffff), // Set the background color
      appBar: AppBar(
        backgroundColor: Color(0xFF00BF63),
        elevation: 0,
        title: Text(
          'References',
          style: TextStyle(
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Manrope',
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionTitle('1. Image References'),
            buildExample(
              '- (2019). First Aid Reference Guide (4th ed.). St. John Ambulance\n'
                  '- Fracture management with minimal resources for Femoral neck and head fractures with hip dislocation. (2022). Aofoundation. https://surgeryreference.aofoundation.org/orthopedic-trauma/adult-trauma/proximal-femur/femoral-neck-and-head-fracture-with-hip-dislocation/fracture-management-with-minimal-resources',
            ),
            SizedBox(height: 16.0),
            buildSectionTitle('2. Information References'),
            SizedBox(height: 7.0),

            buildSectionContent(
              'This section lists the references for the medical information used throughout the app. It provides the sources, such as textbooks, research articles, or online medical resources used',
            ),
            buildExample(
              '- (2014).ACEP First Aid Manual 5th Edition: The Step-by-Step Guide for Everyone (5th ed.). DK.\n'
                  "- Auerbach, P. S., Cushing, T. A., & Harris, N. S. (2013). Auerbach's Wilderness Medicine (7th ed.). Elsevier.\n"
                  "- Walls, R., Hockberger, R., Gausche-Hill, M., Erickson, T. B., & Wilcox, S. R. (2022). Rosen's emergency medicine: Concepts and clinical practice (10th ed., Vols. 1–2). Elsevier.\n"
                  "- Tintinalli, J. E., Ma, O. J., Yealy, D., Meckler, G. D., Stapczynski, J. S., Cline, D. M., & Thomas, S. H. (2019). Tintinalli's emergency medicine: A comprehensive study guide (9th ed.). McGraw-Hill Education.\n"
                  "- (2019). First Aid Reference Guide (4th ed.). St. John Ambulance\n\n"
                  "- Understanding the Dangers of Alcohol Overdose | National Institute on Alcohol Abuse and Alcoholism (NIAAA). (2024). Nih.gov. https://www.niaaa.nih.gov/publications/brochures-and-fact-sheets/understanding-dangers-of-alcohol-overdose\n"
                  "- EPIPEN® (epinephrine injection, USP) Auto-Injectors| How to use. (2020). Epipen.com. https://www.epipen.com/en/about-epipen-and-generic/how-to-use-epipen\n"
                  "- Angina - Symptoms and causes. (2024). Mayo Clinic; https://www.mayoclinic.org/diseases-conditions/angina/symptoms-causes/syc-20369373\n"
                  "- Animal Bites and Rabies. Hopkinsmedicine.org. https://www.hopkinsmedicine.org/health/conditions-and-diseases/animal-bites-and-rabies#:~:text=Watch%20for%20signs%20of%20infection,any%20of%20these%20symptoms%20happen\n"
                  "- Asthma attack - Diagnosis and treatment - Mayo Clinic. (2024). Mayoclinic.org; https://www.mayoclinic.org/diseases-conditions/asthma-attack/diagnosis-treatment/drc-20354274\n"
                  "- How to treat minor cuts. (2022). Aad.org. https://www.aad.org/public/everyday-care/injured-skin/burns/treat-minor-cuts\n"
                  "- Fingertip Injuries and Amputations - OrthoInfo - AAOS. (2022). https://orthoinfo.aaos.org/en/diseases--conditions/fingertip-injuries-and-amputations\n"
                  "- Crush Injury and Crush Syndrome. (2009). ACEP.org. https://www.acep.org/imports/clinical-and-practice-management/resources/ems-and-disaster-preparedness/disaster-preparedness-grant-projects/cdc---blast-injury/cdc-blast-injury-fact-sheets/crush-injury-and-crush-syndrome#:~:text=Crush%20injury%20is%20defined%20as,%2C%20and%20trunk%20(9%25).\n"
                  "- Hyperglycemia (High Blood Glucose) | American Diabetes Association. https://diabetes.org/living-with-diabetes/treatment-care/hyperglycemia\n"
                  "- Knocked Out Teeth - American Association of Endodontists. (2017). American Association of Endodontists. https://www.aae.org/patients/dental-symptoms/knocked-out-teeth/.\n"
                  "- 2020 American Heart Association Guidelines for CPR and ECC. (2020). American Heart Association. https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines",
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for section titles (bold text)
  Widget buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
        fontFamily: 'Manrope',
      ),
    );
  }

  // Helper widget for regular content text
  Widget buildSectionContent(String content) {
    return Text(
      content,
      style: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.normal,
        fontFamily: 'Manrope',
      ),
    );
  }

  // Helper widget for example or additional tips (italic text or smaller font)
  Widget buildExample(String example) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Text(
        example,
        style: TextStyle(
          fontSize: 15.0,
          fontFamily: 'Manrope',
          color: Colors.grey[800],
        ),
      ),
    );
  }
}
