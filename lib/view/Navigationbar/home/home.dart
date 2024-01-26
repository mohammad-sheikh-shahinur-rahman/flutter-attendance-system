import 'dart:ffi';

import 'package:attendance/view/Navigationbar/leaveapplication/leaveapplication.dart';
import 'package:attendance/view/notification/notifications.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:slidable_button/slidable_button.dart';

class home extends StatelessWidget {
  const home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ListTile(
          leading: CircleAvatar(
            foregroundImage: AssetImage("assets/avater1.jpg"),
          ),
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
        padding: EdgeInsets.all(18),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          children: [
            //Check in
            Container(
              child: Padding(
                padding: const EdgeInsets.all(23),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.arrow_circle_up_outlined,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          "Check In",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ],
                    ),
                    Text(
                      "12.20 am",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color.fromARGB(255, 217, 195, 220),
              ),
            ),
            //Check Out
            card(
              title: "Check Out",
              icon: Icons.arrow_circle_up_outlined,
              time: "11.20 pm",
            ),
            //Break Time
            card(
              title: "Break Time",
              icon: Icons.coffee,
              time: "11.20 am",
            ),
            //Total Attendance
            card(
              title: "Total Days",
              icon: Icons.calendar_month,
              time: "28 Days",
            ),
            //Total number of leave
            card(
              title: "Total Leave",
              icon: Icons.time_to_leave,
              time: "10 Days",
            ),
            //Remain Leave
            card(
              title: "Leave Balance",
              icon: Icons.balance,
              time: "6 Days",
            ),
            card(
              title: "Leave Balance",
              icon: Icons.balance,
              time: "6 Days",
            ),
            card(
              title: "Leave Balance",
              icon: Icons.balance,
              time: "6 Days",
            ),
            SizedBox(
              height: 15,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.to(leaveapplication());
        },
        backgroundColor: Color.fromARGB(255, 146, 122, 149),
        label: Text(
          "Apply Leave",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget card({
    required String title,
    required dynamic icon,
    required dynamic time,
  }) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(23),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon),
                SizedBox(
                  width: 10,
                ),
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ],
            ),
            Text(
              "$time",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color.fromARGB(255, 217, 195, 220),
      ),
    );
  }
}
