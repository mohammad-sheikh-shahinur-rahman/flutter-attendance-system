import 'package:attendance/view/Navigationbar/dashboard/dashboard.dart';
import 'package:attendance/view/Navigationbar/profile/profile.dart';
import 'package:attendance/view/Navigationbar/report/report.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class navigationbar extends StatelessWidget {
  const navigationbar({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: TabBarView(
          children: [
            dashboard(),
            report(),
            profile(),
          ],
        ),
        bottomNavigationBar: Container(
          height: 80,
          width: MediaQuery.of(context).size.width,
          child: TabBar(
            indicatorWeight: .1,
            labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            unselectedLabelStyle:
                TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            unselectedLabelColor: Colors.black,
            labelColor: Colors.deepPurple,
            tabs: [
              Tab(
                text: "Home",
                icon: FaIcon(
                  FontAwesomeIcons.house,
                ),
              ),
              Tab(
                text: "Category",
                icon: FaIcon(
                  FontAwesomeIcons.list,
                ),
              ),
              Tab(
                text: "Cart",
                icon: FaIcon(
                  FontAwesomeIcons.cartPlus,
                ),
              ),
              Tab(
                text: "Profile",
                icon: FaIcon(
                  FontAwesomeIcons.person,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
