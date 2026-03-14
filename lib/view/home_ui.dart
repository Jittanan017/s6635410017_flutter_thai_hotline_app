import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/view/about_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_a_home_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_b_home_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_c_home_ui.dart';
import 'package:flutter_thai_hotline_app/view/sub_d_home_ui.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  int selectedNumberIndex = 0;

  List bodyShow = [
    SubAHomeUi(),
    SubBHomeUi(),
    SubCHomeUi(),
    SubDHomeUi(),
    AboutUi(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "สายด่วน THAILAND",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,),
        ),
        backgroundColor: Color.fromARGB(255, 7, 55, 110),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline),
            color: Colors.white,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutUi()),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            selectedNumberIndex = value;
          });
        },
        currentIndex: selectedNumberIndex,
        selectedItemColor: Color.fromARGB(255, 18, 78, 169),
        unselectedItemColor: Color.fromARGB(255, 120, 137, 234),
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.directions_car,
            ),
            label: 'การเดินทาง',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.local_police,
            ),
            label: 'อุบัติเหตุ-เหตุฉุกเฉิน',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.account_balance,
            ),
            label: 'ธนาคาร',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.electrical_services,
            ),
            label: 'สาธารณูปโภค',
          ),
        ],
      ),
      body: bodyShow[selectedNumberIndex],
      
    );
  }
}
