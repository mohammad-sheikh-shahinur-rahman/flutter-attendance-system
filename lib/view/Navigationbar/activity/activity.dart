import 'package:attendance/view/Navigationbar/activity/post.dart';
import 'package:attendance/view/Navigationbar/activity/upcoming.dart';
import 'package:flutter/material.dart';

class activity extends StatelessWidget {
  const activity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Activity",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(80),
                ),
              ),
              child: TabBar(
                labelColor: Colors.black,
                tabs: [
                  Tab(
                    text: "All",
                  ),
                  Tab(
                    text: "Poets",
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Expanded(
              child: TabBarView(
                children: [
                  upcoming(),
                  post(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
