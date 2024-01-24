import 'package:attendance/view/notification/notifications.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class dashboard extends StatelessWidget {
  const dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ListTile(
          leading: CircleAvatar(),
          title: Text("Tarikul Abir"),
          subtitle: Text("tarikulabir931@gmail.com"),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.fromLTRB(0, 0, 10, 0),
            child: InkWell(
              onTap: () {
                Get.to(notifications());
              },
              child: Icon(Icons.notifications),
            ),
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.fromLTRB(20, 50, 20, 20),
        child: Column(
          children: [],
        ),
      ),
    );
  }
}
