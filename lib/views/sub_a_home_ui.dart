import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/travel_hotline.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUi extends StatefulWidget {
  const SubAHomeUi({super.key});

  @override
  State<SubAHomeUi> createState() => _SubAHomeUiState();
}

class _SubAHomeUiState extends State<SubAHomeUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  List<TravelHotline> travelHotlines = [
    TravelHotline(
      name: 'กรมทางหลวงชนบท',
      hotline: '1146',
      image: 'assets/images/imgA1.png',
    ),
    TravelHotline(
      name: 'ตำรวจท่องเที่ยว',
      hotline: '1155',
      image: 'assets/images/imgA2.png',
    ),
    TravelHotline(
      name: 'ตำรวจทางหลวง',
      hotline: '1193',
      image: 'assets/images/imgA3.png',
    ),
    TravelHotline(
      name: 'ข้อมูลการจราจร',
      hotline: '1197',
      image: 'assets/images/imgA4.png',
    ),
    TravelHotline(
      name: 'ขสมก.',
      hotline: '1348',
      image: 'assets/images/imgA5.png',
    ),
    TravelHotline(
      name: 'บขส.',
      hotline: '1490',
      image: 'assets/images/imgA6.png',
    ),
    TravelHotline(
      name: 'เส้นทางบนทางด่วน',
      hotline: '1543',
      image: 'assets/images/imgA7.png',
    ),
    TravelHotline(
      name: 'กรมทางหลวง',
      hotline: '1586',
      image: 'assets/images/imgA8.png',
    ),
    TravelHotline(
      name: 'การรถไฟแห่งประเทศไทย',
      hotline: '1690',
      image: 'assets/images/imgA9.png',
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
                  const Color(0xFF5D4037),
                  const Color.fromARGB(255, 0, 0, 0),
                ],
              ),
            ),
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
                  'การเดินทาง',
                  style: GoogleFonts.athiti(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Image.asset(
                  'assets/images/travel.png',
                  width: 180,
                  height: 180,
                ),
                SizedBox(height: 10),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF5D4037),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ListView.separated(
                      padding: EdgeInsets.all(8),
                      itemCount: travelHotlines.length,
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
                                  travelHotlines[index].image!,
                                  width: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(
                                travelHotlines[index].name!,
                                style: TextStyle(
                                  color:
                                      const Color.fromARGB(255, 255, 255, 255),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                travelHotlines[index].hotline!,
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
                                      travelHotlines[index].hotline!);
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
