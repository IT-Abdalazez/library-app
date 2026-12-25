import 'package:flutter/material.dart';
import 'package:trening/order_request_screen.dart';
import 'auth_widgets.dart';
import 'login_screen.dart';
import 'order_request_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  void logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('تسجيل الخروج'),
        content: Text('متأكد بدك تطلع من حسابك؟'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                (route) => false,
              );
            },
            child: Text('خروج'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('المكتبة'),
          backgroundColor: ink,
          foregroundColor: paper,
          actions: [
            IconButton(
              icon: Icon(Icons.logout),
              onPressed: () {
                logout(context);
              },
            ),
          ],
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OrderRequestScreen()),
              );
            },
            child: Text('طلب استعارة'),
          ),
        ),
      ),
    );
  }
}