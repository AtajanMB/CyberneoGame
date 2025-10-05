import 'package:flutter/material.dart';

Widget neonButton(String text, Color glowColor, Color backgroundColor,
    Color borderColor, VoidCallback onTap) {
  // Pass the callback for click action
  return GestureDetector(
    onTap: onTap, // Make it clickable
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: glowColor,
            blurRadius: 15,
            spreadRadius: 7,
          ),
        ],
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontFamily: 'Unbounded',
              shadows: [
                Shadow(
                  blurRadius: 20,
                  color: glowColor,
                  offset: Offset(0, 0),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
