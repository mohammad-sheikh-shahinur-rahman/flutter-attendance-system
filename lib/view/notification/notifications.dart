import 'package:flutter/material.dart';
import 'package:get/get.dart';

class notifications extends StatelessWidget {
  const notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Notification",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              mycard(),
              mycard(),
              mycard(),
              mycard(),
              mycard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget mycard() {
    return SizedBox(
      width: Get.width,
      height: 90,
      child: Card(
        color: Color.fromARGB(255, 217, 195, 220),
        child: ListTile(
          leading: Icon(Icons.notifications),
          title: Text("Attendance"),
          subtitle: Text("bbkbkj jhjiojo jhiuhih giuhoui gii uguig huh"),
          trailing: Text("2min ago"),
        ),
      ),
    );
  }
}
