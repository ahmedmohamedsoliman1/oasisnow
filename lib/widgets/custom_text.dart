import 'package:flutter/material.dart';

Widget customText({
  required String text,
  double size = 16,
  FontWeight weight = FontWeight.normal,
  Color color = Colors.white,
  TextAlign align = TextAlign.start,
  double? height,
  int? maxLines,
}) {
  return Text(
    text,
    textAlign: align,
    maxLines: maxLines,
    overflow: maxLines != null ? TextOverflow.ellipsis : null,
    style: TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      fontFamily: "Satoshi Variable",
    ),
  );
}