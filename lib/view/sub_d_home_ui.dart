import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        SizedBox(height: 10),

        Text(
          "สายด่วน\nสาธารณูปโภค",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),

        SizedBox(height: 20),

        Container(
          height: 120,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Image.asset("assets/images/utilities.png"),
        ),

        SizedBox(height: 20),

        hotlineCard("การไฟฟ้านครหลวง", "1130", "assets/images/d1130.png"),
        hotlineCard("การไฟฟ้าส่วนภูมิภาค", "1129", "assets/images/d1129.png"),
        hotlineCard("การไฟฟ้าฝ่ายผลิต", "1416", "assets/images/d1416.png"),
        hotlineCard("การประปานครหลวง", "1125", "assets/images/d1125.png"),
        hotlineCard("การประปาส่วนภูมิภาค", "1662", "assets/images/d1662.jpg"),
        hotlineCard("TRUE", "1242", "assets/images/d1242.png"),
        hotlineCard("DTAC", "1678", "assets/images/d1678.png"),
        hotlineCard("AIS", "1175", "assets/images/d1175.jpg"),
        hotlineCard("TOT", "1100", "assets/images/d1100.png"),
      ],
    );
  }

  Widget hotlineCard(String title, String phone, String image) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.only(bottom: 12),

      child: ListTile(
        leading: CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage(image),
          backgroundColor: Colors.white,
        ),

        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),

        subtitle: Text(phone),

        trailing: IconButton(
          icon: Icon(Icons.call),
          onPressed: () {
            _makePhoneCall(phone);
          },
        ),
      ),
    );
  }
}