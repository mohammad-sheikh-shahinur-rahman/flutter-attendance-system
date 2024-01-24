import 'package:flutter/material.dart';
import 'package:get/get.dart';

class report extends StatelessWidget {
  const report({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Attendance Report",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          InkWell(
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 15, 0),
              child: Icon(
                Icons.search,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              mycard(name: 'Abir'),
              mycard(name: 'Abir'),
              mycard(name: 'Abir'),
              mycard(name: 'Abir'),
              mycard(name: 'Abir'),
              mycard(name: 'Abir'),
              mycard(name: 'Abir'),
              mycard(name: 'Abir'),
              mycard(name: 'Abir'),
              mycard(name: 'Abir'),
            ],
          ),
        ),
      ),
    );
  }

  Widget mycard({required String name}) {
    return SizedBox(
      width: Get.width,
      height: 90,
      child: Card(
        child: ListTile(
          leading: CircleAvatar(),
          title: Text(name),
          subtitle: Row(
            children: [
              Text(
                "Entry: 11.20",
                style: TextStyle(color: Colors.green),
              ),
              Spacer(),
              Text("Exit: 11.40")
            ],
          ),
          trailing: Text("2h30m"),
        ),
      ),
    );
  }
}
