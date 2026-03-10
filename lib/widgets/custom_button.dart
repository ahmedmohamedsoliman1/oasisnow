import 'package:flutter/material.dart';

Widget customButton({
  required VoidCallback onTap,
  Widget? child,
  String? text,
  Color? backgroundColor,
  Gradient? gradient,
  double width = double.infinity,
  double height = 55,
  double borderRadius = 12,
  BorderSide? border,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        gradient: gradient,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.fromBorderSide(border ?? BorderSide.none),
      ),
      child: Center(
        child: child ?? Text(
          text ?? "",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: "Satoshi Variable",
          ),
        ),
      ),
    ),
  );
}