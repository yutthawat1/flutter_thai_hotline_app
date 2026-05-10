// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/views/about_ui.dart';
import 'package:flutter_thai_hotline_app/views/sub_a_home_ui.dart';
import 'package:flutter_thai_hotline_app/views/sub_b_home_ui.dart';
import 'package:flutter_thai_hotline_app/views/sub_c_home_ui.dart';
import 'package:flutter_thai_hotline_app/views/sub_d_home_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  int currentIndex = 0;
  final List<String> backgroundImages = [
    'assets/images/bgA.png',
    'assets/images/bgB.png',
    'assets/images/bgC.png',
    'assets/images/bgD.png',
  ];

  final List<Color> iconColors = [
    const Color(0xFF5D4037),
    const Color(0xFFB71C1C),
    const Color(0xFF2E7D32),
    const Color(0xFF6A1B9A),
  ];

  int selectedIndex = 0;
  List subpage = [
    SubAHomeUi(),
    SubBHomeUi(),
    SubCHomeUi(),
    SubDHomeUi(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Image(
          image: AssetImage(backgroundImages[selectedIndex]),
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
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline_rounded),
            color: const Color.fromARGB(118, 255, 255, 255),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutUi()),
              );
            },
          ),
        ],
        centerTitle: true,
      ),
      body: subpage[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        currentIndex: selectedIndex,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        selectedItemColor: iconColors[selectedIndex],
        unselectedItemColor: const Color.fromARGB(199, 255, 255, 255),
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.directions_car,
            ),
            label: 'การเดินทาง',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.warning_amber_rounded,
            ),
            label: 'เหตุฉุกเฉิน',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.account_balance_rounded,
            ),
            label: 'ธนาคาร',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.lightbulb,
            ),
            label: 'สาธาราณูปโภค',
          ),
        ],
      ),
    );
  }
}
