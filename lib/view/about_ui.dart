import 'package:flutter/material.dart';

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
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "สายด่วน THAILAND",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 18, 78, 169),
        iconTheme: IconThemeData(color: Colors.white),
      ),

      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          SizedBox(height: 10),

          Text(
            "ผู้จัดทำ",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 20),

          Container(height: 120, child: Image.asset("assets/images/sau.png")),

          SizedBox(height: 10),

          Text(
            "มหาวิทยาลัยเอเชียอาคเนย์",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),
          ),

          SizedBox(height: 30),

          Image.asset(
            "assets/images/jittanan.jpg",
            height: 400,
            width: 200,
            fit: BoxFit.cover,
          ),

          SizedBox(height: 20),

          Text(
            "6635410017",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 10),

          Text(
            "นางสาวจิตตานันท์ ปาวสกุล",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 10),

          Text(
            "s6635410017@sau.ac.th",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 10),

          Text(
            "สาขาระบบสารสนเทศเพื่อธุรกิจดิจิทัล",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 10),

          Text(
            "คณะบริหารธุรกิจ",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
