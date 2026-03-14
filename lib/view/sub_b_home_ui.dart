import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        SizedBox(height: 10),

        Text(
          "สายด่วน\nอุบัติเหตุ-เหตุฉุกเฉิน",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),

        SizedBox(height: 20),

        Container(
          height: 120,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Image.asset("assets/images/emergency.png"),
        ),

        SizedBox(height: 20),

        hotlineCard("เหตุด่วน เหตุร้าย", "191", "assets/images/b191.jpg"),
        hotlineCard("แจ้งไฟไหม้ สัตว์เข้าบ้าน", "199", "assets/images/b199.jpg"),
        hotlineCard("สายด่วนรถหาย (ตำรวจแห่งชาติ)", "1192", "assets/images/b191.jpg"),
        hotlineCard("อุบัติเหตุทางน้ำ", "1196", "assets/images/b1196.jpg"),
        hotlineCard("แจ้งคนหาย", "1300", "assets/images/b1300.jpg"),
        hotlineCard("ศูนย์ปลอดภัยคมนาคม", "1356", "assets/images/b1356.jpg"),
        hotlineCard("หน่วยแพทย์กู้ชีพ", "1554", "assets/images/b1554.jpg"),
        hotlineCard("ศูนย์เอราวัณ", "1646", "assets/images/b1646.jpg"),
        hotlineCard("เจ็บป่วยฉุกเฉิน", "1669", "assets/images/b1669.jpg"),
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