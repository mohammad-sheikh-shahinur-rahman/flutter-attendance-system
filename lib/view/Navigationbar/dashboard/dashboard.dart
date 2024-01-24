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
          trailing: InkWell(
            onTap: () {
              Get.to(notifications());
            },
            child: Icon(Icons.notifications),
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          children: [
            Container(
              color: Colors.amber,
            ),
            Container(
              color: Colors.purple,
            ),
            Container(
              color: Colors.amber,
            ),
            Container(
              color: Colors.purple,
            ),
            Container(
              color: Colors.amber,
            ),
            Container(
              color: Colors.purple,
            ),
            Container(
              color: Colors.amber,
            ),
            Container(
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget card() {
    return Card(
      child: Text("data"),
    );
  }
}
