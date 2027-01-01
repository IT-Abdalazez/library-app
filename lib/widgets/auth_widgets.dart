import 'package:flutter/material.dart';

Color black = Color(0xFF1A0E08);
Color khramane = Color(0xFFE0A458);
Color paper = Color(0xFFF5E6CC);

String authImage = 'images/login_bg.webp';

Widget authBackground(BuildContext context, Widget child) {
  return Directionality(
    textDirection:  Directionality.of(context),
    child: Scaffold(
      backgroundColor: black,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(authImage),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: child,
          ),
        ),
      ),
    ),
  );
}

InputDecoration authField(String label, IconData icon) {
  return InputDecoration(
    labelText: label,
    labelStyle: TextStyle(color: paper),
    prefixIcon: Icon(icon, color: khramane),
    filled: true,
    fillColor: Colors.black38,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  );
}

Widget authButton(String text, bool loading, VoidCallback onPressed) {
  return SizedBox(
    width: double.infinity,
    height: 50,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF1F4D3A),
        foregroundColor: paper,
      ),
      onPressed: loading ? null : onPressed,
      child: loading ? CircularProgressIndicator() : Text(text),
    ),
  );
}
