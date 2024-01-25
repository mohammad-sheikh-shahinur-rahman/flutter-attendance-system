import 'package:attendance/view/Navigationbar/activity/post.dart';
import 'package:attendance/view/Navigationbar/activity/upcoming.dart';
import 'package:flutter/material.dart';

class activity extends StatelessWidget {
  const activity({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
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
          body: TabBar(
            tabs: [
              Tab(
                text: "Home",
              ),
              Tab(
                text: "Home",
              ),
              Tab(
                text: "Home",
              )
            ],
          )),
    );
  }
}
