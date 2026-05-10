// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutUi extends StatefulWidget {
  const AboutUi({super.key});

  @override
  State<AboutUi> createState() => _AboutUiState();
}

class _AboutUiState extends State<AboutUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Image(
          image: AssetImage('assets/images/bg_ab.png'),
          fit: BoxFit.cover,
        ),
        title: Text(
          'สายด่วน THAILAND',
          style: TextStyle(
            color: const Color.fromARGB(255, 255, 255, 255),
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFFFFC107),
              const Color.fromARGB(255, 0, 0, 0),
            ],
          ),
        ),
        child: Center(
            child: Column(
          children: [
            SizedBox(
              height: 30,
            ),
            Text(
              'ผู้จัดทำ',
              style: GoogleFonts.mitr(
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Image(
              image: AssetImage('assets/images/SAU.png'),
              width: 150,
              height: 155,
            ),
            Text(
              'มหาวิทยาลัยเอเชียอาคเนย์',
              style: GoogleFonts.mitr(
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 20,
            ),
            CircleAvatar(
              radius: 75,
              backgroundColor: Color.fromARGB(255, 0, 112, 146),
              backgroundImage: AssetImage(
                'assets/images/me.jpg',
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    width: 4,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'รหัสนักศึกษา 6852D10016',
              style: GoogleFonts.mitr(
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'นายยุทธวัฒน์ ทองไว',
              style: GoogleFonts.mitr(
                color: const Color.fromARGB(255, 255, 255, 255),
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'yutthawat9600@gmail.com',
              style: GoogleFonts.mitr(
                color: const Color.fromARGB(255, 214, 214, 214),
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'สาขาวิชา เทคโนโลยีดิจิทัลและนวัตกรรม',
              style: GoogleFonts.mitr(
                color: const Color.fromARGB(255, 214, 214, 214),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'คณะ ศิลปศาสตร์และวิทยาศาสตร์',
              style: GoogleFonts.mitr(
                color: const Color.fromARGB(255, 214, 214, 214),
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Image(
              image: AssetImage('assets/images/logo_sau.png'),
              width: 100,
              height: 100,
            ),
          ],
        )),
      ),
    );
  }
}
