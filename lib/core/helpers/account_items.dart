import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

Widget accountMenuItem(String svgPath, String title) {
  return ListTile(
    leading: SvgPicture.asset(
      svgPath,
      width: 24,
      height: 24,
      color: Colors.black,
    ),
    title: Text(title),
    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    onTap: () {},
  );
}

