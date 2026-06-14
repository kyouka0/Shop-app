import 'package:flutter/material.dart';

class LoginWidget extends StatelessWidget {
  final TextEditingController controller;
  final String lable;
  final IconData iconn;
  const LoginWidget({
    super.key,
    required this.controller,
    required this.lable,
    required this.iconn,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'plz enter this field';
        }
        return null;
      },
      decoration: InputDecoration(
        label: Text(lable),
        suffix: Icon(iconn),
        border: OutlineInputBorder(),
      ),
    );
  }
}
