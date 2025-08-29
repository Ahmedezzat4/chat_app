import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomButtom extends StatelessWidget {
  CustomButtom({this.onTap, required this.buttomText});
  VoidCallback? onTap;
  String buttomText;
  @override
  Widget build(Object context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        width: double.infinity,
        height: 60,
        child: Center(
          child: Text(
            buttomText,
            style: const TextStyle(color: Colors.black),
          ),
        ),
      ),
    );
  }
}
