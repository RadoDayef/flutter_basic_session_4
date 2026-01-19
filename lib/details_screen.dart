import 'package:flutter/material.dart';
import 'package:flutter_basic_session_4/user.dart';

class DetailsScreen extends StatelessWidget {
  final User user;

  const DetailsScreen(this.user, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Center(
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.center, children: [Text(user.name), Text(user.gender), Text(user.age.toString())]),
      ),
    );
  }
}
