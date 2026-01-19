import 'package:flutter/material.dart';
import 'package:flutter_basic_session_4/details_screen.dart';
import 'package:flutter_basic_session_4/user.dart';
import 'package:flutter_basic_session_4/user_message_container.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<User> getUserFromBackEnd() {
      return [
        User(age: 10, name: "Ahmed", gender: "Male"),
        User(age: 10, name: "Khaled", gender: "Male"),
        User(age: 10, name: "Mourad", gender: "Male"),
        User(age: 10, name: "Mohamed", gender: "Male"),
        User(age: 10, name: "Ibrahim", gender: "Male"),
        User(age: 10, name: "Rawan", gender: "Female"),
        User(age: 10, name: "Ziad", gender: "Male"),
      ];
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: Container(height: 100, color: Colors.greenAccent)),
                Expanded(child: Container(height: 100, color: Colors.brown)),
              ],
            ),
            ListView.separated(
              shrinkWrap: true,
              itemCount: getUserFromBackEnd().length,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (_, int index) {
                User user = getUserFromBackEnd()[index];
                return InkWell(
                  onTap: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) => DetailsScreen(user)));
                  },
                  child: UserMessageContainer(user: user),
                );
              },
              separatorBuilder: (_, _) {
                return Container(height: 10);
              },
            ),
            // ListView.builder(
            //   shrinkWrap: true,
            //   itemCount: getUserFromBackEnd().length,
            //   physics: NeverScrollableScrollPhysics(),
            //   itemBuilder: (_, int index) {
            //     User user = getUserFromBackEnd()[index];
            //     return UserMessageContainer(user: user);
            //   },
            // ),
            // ListView(
            //   padding: EdgeInsets.all(10),
            //   shrinkWrap: true,
            //   physics: NeverScrollableScrollPhysics(),
            //   children: [UserMessageContainer(users[0]), UserMessageContainer(users[1]), UserMessageContainer(users[2])],
            // ),
          ],
        ),
      ),
    );
  }
}

/// Named
/// Widget
