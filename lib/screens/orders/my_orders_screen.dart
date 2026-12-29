import 'package:flutter/material.dart';
import '../../widgets/auth_widgets.dart';
import 'cart.dart';

class MyOrdersScreen extends StatefulWidget {
  MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => MyOrdersScreenState();
}

class MyOrdersScreenState extends State<MyOrdersScreen> {
  List<String> statuses = ['قيد التحضير', 'تم الإرسال', 'مستلمة'];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ink,
        appBar: AppBar(
          title: Text('طلباتي'),
          backgroundColor: ink,
          foregroundColor: paper,
        ),
        body: orders.isEmpty
            ? Center(
                child: Text('ما عندك طلبات', style: TextStyle(color: paper)),
              )
            : ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text('طلب رقم ${index + 1}'),
                      subtitle: Text(orders[index]['books']!),
                      trailing: DropdownButton<String>(
                        value: orders[index]['status'],
                        items: [
                          for (String status in statuses)
                            DropdownMenuItem(
                              value: status,
                              child: Text(status),
                            ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            orders[index]['status'] = value!;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
