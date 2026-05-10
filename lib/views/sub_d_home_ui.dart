import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/utilities_hotline.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubDHomeUi extends StatefulWidget {
  const SubDHomeUi({super.key});

  @override
  State<SubDHomeUi> createState() => _SubDHomeUiState();
}

class _SubDHomeUiState extends State<SubDHomeUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  List<UtilitiesHotline> UtilitiesHotlines = [
    UtilitiesHotline(
      name: 'การไฟฟ้านครหลวง',
      hotline: '1130',
      image: 'assets/images/imgD1.png',
    ),
    UtilitiesHotline(
      name: 'การไฟฟ้าส่วนภูมิภาค',
      hotline: '1129',
      image: 'assets/images/imgD2.png',
    ),
    UtilitiesHotline(
      name: 'การไฟฟ้าฝ่ายผลิต',
      hotline: '1416',
      image: 'assets/images/imgD3.png',
    ),
    UtilitiesHotline(
      name: 'การประปานครหลวง',
      hotline: '1125',
      image: 'assets/images/imgD4.png',
    ),
    UtilitiesHotline(
      name: 'การประปาส่วนภูมิภาค',
      hotline: '1662',
      image: 'assets/images/imgD5.png',
    ),
    UtilitiesHotline(
      name: 'True',
      hotline: '1242',
      image: 'assets/images/imgD6.png',
    ),
    UtilitiesHotline(
      name: 'Dtac',
      hotline: '1678',
      image: 'assets/images/imgD7.png',
    ),
    UtilitiesHotline(
      name: 'AIS',
      hotline: '1175',
      image: 'assets/images/imgD8.png',
    ),
    UtilitiesHotline(
      name: 'TOT',
      hotline: '1100',
      image: 'assets/images/imgD9.png',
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
                const Color(0xFF6A1B9A),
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
                  'สาธารณูปโภค',
                  style: GoogleFonts.athiti(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Image.asset(
                  'assets/images/utilities.png',
                  width: 180,
                  height: 180,
                ),
                SizedBox(height: 10),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF6A1B9A),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ListView.separated(
                      padding: EdgeInsets.all(8),
                      itemCount: UtilitiesHotlines.length,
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
                                  UtilitiesHotlines[index].image!,
                                  width: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(
                                UtilitiesHotlines[index].name!,
                                style: TextStyle(
                                  color:
                                      const Color.fromARGB(255, 255, 255, 255),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                UtilitiesHotlines[index].hotline!,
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
                                      UtilitiesHotlines[index].hotline!);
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
