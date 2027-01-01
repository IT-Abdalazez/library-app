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
      textDirection: Directionality.of(context),
      child: Scaffold(
        appBar: AppBar(title: Text('طلباتي')),
        body: orders.isEmpty
            ? Center(
                child: Text('ما عندك طلبات', style: TextStyle(color: black)),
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
