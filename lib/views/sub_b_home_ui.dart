import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/emergency_hotline.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubBHomeUi extends StatefulWidget {
  const SubBHomeUi({super.key});

  @override
  State<SubBHomeUi> createState() => _SubBHomeUiState();
}

class _SubBHomeUiState extends State<SubBHomeUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  List<EmergencyHotline> EmergencyHotlines = [
    EmergencyHotline(
      name: 'เหตุด่วน เหตุร้าย',
      hotline: '191',
      image: 'assets/images/imgB1.png',
    ),
    EmergencyHotline(
      name: 'แจ้งไฟไหม้ สัตว์เข้าบ้าน',
      hotline: '199',
      image: 'assets/images/imgB2.png',
    ),
    EmergencyHotline(
      name: 'สายด่วนรถหาย',
      hotline: '1192',
      image: 'assets/images/imgB3.png',
    ),
    EmergencyHotline(
      name: 'อุบัติเหตุทางน้ำ',
      hotline: '1196',
      image: 'assets/images/imgB4.png',
    ),
    EmergencyHotline(
      name: 'แจ้งคนหาย.',
      hotline: '1300',
      image: 'assets/images/imgB5.png',
    ),
    EmergencyHotline(
      name: 'ศูนย์ปลอดภัยคมนาคม.',
      hotline: '1356',
      image: 'assets/images/imgB6.png',
    ),
    EmergencyHotline(
      name: 'หน่วยแพทย์กู้ชีพ',
      hotline: '1554',
      image: 'assets/images/imgB7.png',
    ),
    EmergencyHotline(
      name: 'ศูนย์เอราวัณ',
      hotline: '1646',
      image: 'assets/images/imgB8.png',
    ),
    EmergencyHotline(
      name: 'เจ็บป่วยฉุกเฉิน',
      hotline: '1669',
      image: 'assets/images/imgB9.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                const Color(0xFFB71C1C),
                const Color.fromARGB(255, 0, 0, 0),
              ],
            )),
          ),
          Center(
            child: Column(
              children: [
                SizedBox(height: 10),
                Text(
                  'สายด่วน',
                  style: GoogleFonts.pattaya(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  ' เหตุฉุกเฉิน',
                  style: GoogleFonts.athiti(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Image.asset(
                  'assets/images/emergency.png',
                  width: 180,
                  height: 180,
                ),
                SizedBox(height: 10),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFB71C1C),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ListView.separated(
                      padding: EdgeInsets.all(8),
                      itemCount: EmergencyHotlines.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        return Card(
                          color: const Color.fromARGB(55, 0, 0, 0),
                          elevation: 2,
                          margin: EdgeInsets.symmetric(horizontal: 0),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(75)),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListTile(
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 1, horizontal: 7),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(75),
                                child: Image.asset(
                                  EmergencyHotlines[index].image!,
                                  width: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(
                                EmergencyHotlines[index].name!,
                                style: TextStyle(
                                  color:
                                      const Color.fromARGB(255, 255, 255, 255),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                EmergencyHotlines[index].hotline!,
                                style: TextStyle(
                                  color:
                                      const Color.fromARGB(255, 255, 255, 255),
                                ),
                              ),
                              trailing: IconButton(
                                icon: Icon(
                                  Icons.call,
                                  color: const Color.fromARGB(255, 0, 255, 13),
                                ),
                                onPressed: () {
                                  _makePhoneCall(
                                      EmergencyHotlines[index].hotline!);
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
