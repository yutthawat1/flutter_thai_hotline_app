import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/bank_hotline.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubCHomeUi extends StatefulWidget {
  const SubCHomeUi({super.key});

  @override
  State<SubCHomeUi> createState() => _SubCHomeUiState();
}

class _SubCHomeUiState extends State<SubCHomeUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  List<BankHotline> BankHotlines = [
    BankHotline(
      name: 'กรุงเทพ',
      hotline: '1333',
      image: 'assets/images/imgC1.png',
    ),
    BankHotline(
      name: 'ออมสิน',
      hotline: '1115',
      image: 'assets/images/imgC2.png',
    ),
    BankHotline(
      name: 'กสิกรไทย',
      hotline: '028888888',
      image: 'assets/images/imgC3.png',
    ),
    BankHotline(
      name: 'กรุงไทย',
      hotline: '021111111',
      image: 'assets/images/imgC4.png',
    ),
    BankHotline(
      name: 'กรุงศรี',
      hotline: '1572',
      image: 'assets/images/imgC5.png',
    ),
    BankHotline(
      name: 'ทหารไทยธนชาติ',
      hotline: '1428',
      image: 'assets/images/imgC6.png',
    ),
    BankHotline(
      name: 'Citibank',
      hotline: '1588',
      image: 'assets/images/imgC7.png',
    ),
    BankHotline(
      name: 'LH Bank',
      hotline: '1327',
      image: 'assets/images/imgC8.png',
    ),
    BankHotline(
      name: 'ธนาคารอาคารสงเคราะห์',
      hotline: '026459000',
      image: 'assets/images/imgC9.png',
    ),
    BankHotline(
      name: 'ไทยพาณิชย์',
      hotline: '027777777',
      image: 'assets/images/imgC10.png',
    ),
    BankHotline(
      name: 'ธนาคารเกียรตินาคินภัทร',
      hotline: '021655555',
      image: 'assets/images/imgC11.png',
    ),
    BankHotline(
      name: 'ไทยเครดิต',
      hotline: '026975454',
      image: 'assets/images/imgC12.png',
    ),
    BankHotline(
      name: 'UOB',
      hotline: '022851555',
      image: 'assets/images/imgC13.png',
    ),
    BankHotline(
      name: 'TISCO',
      hotline: '026336000',
      image: 'assets/images/imgC14.png',
    ),
    BankHotline(
      name: 'ธนาคารอิสลาม',
      hotline: '022042766',
      image: 'assets/images/imgC15.png',
    ),
    BankHotline(
      name: 'CIMB Thai',
      hotline: '026267777',
      image: 'assets/images/imgC16.png',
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
                const Color(0xFF2E7D32),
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
                  'ธนาคาร ',
                  style: GoogleFonts.athiti(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Image.asset(
                  'assets/images/bank.png',
                  width: 180,
                  height: 180,
                ),
                SizedBox(height: 10),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ListView.separated(
                      padding: EdgeInsets.all(8),
                      itemCount: BankHotlines.length,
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
                                  BankHotlines[index].image!,
                                  width: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(
                                BankHotlines[index].name!,
                                style: TextStyle(
                                  color:
                                      const Color.fromARGB(255, 255, 255, 255),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                BankHotlines[index].hotline!,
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
                                  _makePhoneCall(BankHotlines[index].hotline!);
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
