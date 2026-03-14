import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        SizedBox(height: 10),

        Text(
          "สายด่วน\nธนาคาร",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),

        SizedBox(height: 20),

        Container(
          height: 120,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Image.asset("assets/images/bank.png"),
        ),

        SizedBox(height: 20),

        hotlineCard("ธนาคารกรุงเทพ", "1333", "assets/images/c1333.png"),
        hotlineCard("ธนาคารออมสิน", "1115", "assets/images/c1115.png"),
        hotlineCard("ธนาคารกสิกรไทย", "028888888", "assets/images/c028.png"),
        hotlineCard("ธนาคารกรุงไทย", "021111111", "assets/images/c021.jpg"),
        hotlineCard("ธนาคารกรุงศรี", "1572", "assets/images/c1572.jpg"),
        hotlineCard("ธนาคารทีเอ็มบีธนชาต (TTB)", "1428", "assets/images/c1428.png"),
        hotlineCard("ธนาคารซิตี้แบงก์", "1588", "assets/images/c1588.png"),
        hotlineCard("ธนาคารแลนด์ แอนด์ เฮ้าส์", "1327", "assets/images/c1327.jpg"),
        hotlineCard("ธนาคารอาคารสงเคราะห์ (ธอส.)", "026459000", "assets/images/c026.jpg"),
        hotlineCard("ธนาคารไทยพาณิชย์ (SCB)", "027777777", "assets/images/c027.png"),
        hotlineCard("ธนาคารเกียรตินาคินภัทร (KKP)", "021655555", "assets/images/c0216.png"),
        hotlineCard("ธนาคารไทยเครดิต", "026975454", "assets/images/c0269.png"),
        hotlineCard("ธนาคารยูโอบี (UOB)", "022851555", "assets/images/c022.png"),
        hotlineCard("ธนาคารทิสโก้ (TISCO)", "026336000", "assets/images/c0263.png"),
        hotlineCard("ธนาคารอิสลามแห่งประเทศไทย", "022042766", "assets/images/c0220.png"),
        hotlineCard("ธนาคารซีไอเอ็มบี ไทย (CIMB THAI)", "026267777", "assets/images/c0262.png"),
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