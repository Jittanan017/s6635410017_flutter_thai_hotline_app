import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        SizedBox(height: 10),

        Text(
          "สายด่วน\nการเดินทาง",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),

        SizedBox(height: 20),

        Container(
          height: 120,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Image.asset("assets/images/travel.png"),
        ),

        SizedBox(height: 20),

        hotlineCard("กรมทางหลวงชนบท", "1146", "assets/images/a1146.jpg"),
        hotlineCard("ตำรวจท่องเที่ยว", "1155", "assets/images/a1155.jpg"),
        hotlineCard("ตำรวจทางหลวง", "1193", "assets/images/a1193.jpg"),
        hotlineCard("ข้อมูลจราจร", "1197", "assets/images/a1197.jpg"),
        hotlineCard("ขสมก.", "1348", "assets/images/a1348.jpg"),
        hotlineCard("บขส.", "1490", "assets/images/a1490.jpg"),
        hotlineCard("เส้นทางบนทางด่วน", "1543", "assets/images/a1543.jpg"),
        hotlineCard("กรมทางหลวง", "1586", "assets/images/a1586.jpg"),
        hotlineCard("การรถไฟแห่งประเทศไทย", "1690", "assets/images/a1690.jpg"),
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
