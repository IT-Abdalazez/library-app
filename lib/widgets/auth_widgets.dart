import 'package:flutter/material.dart';

Color ink = Color(0xFF1A0E08);
Color amber = Color(0xFFE0A458);
Color paper = Color(0xFFF5E6CC);

String authImage = 'images/login_bg.webp';

Widget authBackground(BuildContext context, Widget child) {
  return Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      backgroundColor: ink,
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
    prefixIcon: Icon(icon, color: amber),
    filled: true,
    fillColor: Colors.black45,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  );
}

Widget authButton(String text, bool loading, VoidCallback onPressed) {
  return SizedBox(
    width: double.infinity,
    height: 50,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: amber,
        foregroundColor: ink,
      ),
      onPressed: loading ? null : onPressed,
      child: loading ? CircularProgressIndicator() : Text(text),
    ),
  );
}
