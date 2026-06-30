import 'package:flutter/material.dart';

class MenuHeaderWidget extends StatelessWidget {
  const MenuHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'asset/images/drawer_header.png',
      width: double.infinity,
      fit: BoxFit.fitWidth,
    );
  }
}
