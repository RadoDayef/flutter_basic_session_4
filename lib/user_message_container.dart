import 'package:flutter/material.dart';
import 'package:flutter_basic_session_4/user.dart';

class UserMessageContainer extends StatelessWidget {
  final User user;

  const UserMessageContainer({required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(color: Colors.grey, borderRadius: BorderRadius.circular(25)),
      child: Text("${user.name}: ${user.gender}", style: TextStyle(fontSize: 50)),
    );
  }
}
