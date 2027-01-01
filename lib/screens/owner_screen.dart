import 'package:flutter/material.dart';

import 'member_three_work.dart'
    show
        AddBookTab,
        OwnerOrdersTab,
        LibraryOrder,
        orderStatusLabel,
        paymentStatusLabel,
        BookOrderStatus,
        PaymentStatus;
import 'orders/cart.dart';

class OwnerScreen extends StatefulWidget {
  OwnerScreen({super.key});

  @override
  State<OwnerScreen> createState() => OwnerScreenState();
}

class OwnerScreenState extends State<OwnerScreen> {
  // بيحوّل طلباتك للشكل اللي بتفهمه صفحة رفيقك
  List<LibraryOrder> getOrders() {
    List<LibraryOrder> list = [];
    for (int i = 0; i < orders.length; i++) {
      list.add(
        LibraryOrder(
          id: '${i + 1}',
          bookName: orders[i]['books']!,
          customerName: 'مستخدم تجريبي',
          quantity: orders[i]['books']!.split('\n').length,
          totalPrice: 0, // السعر بيجي من الخادم بعدين
          status: BookOrderStatus.values.firstWhere(
            (s) => orderStatusLabel(s) == orders[i]['status'],
          ),
          paymentStatus: orders[i]['payment'] == 'مدفوع'
              ? PaymentStatus.paid
              : PaymentStatus.unpaid,
        ),
      );
    }
    return list;
  }

  void updateOrder(
    LibraryOrder order, {
    BookOrderStatus? status,
    PaymentStatus? paymentStatus,
  }) {
    int index = int.parse(order.id) - 1;
    setState(() {
      if (status != null) {
        orders[index]['status'] = orderStatusLabel(status);
      }
      if (paymentStatus != null) {
        orders[index]['payment'] = paymentStatusLabel(paymentStatus);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Directionality.of(context),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text('إدارة المكتبة'),
            bottom: TabBar(
              tabs: [
                Tab(text: 'الطلبات'),
                Tab(text: 'إضافة كتاب'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              OwnerOrdersTab(orders: getOrders(), onUpdateOrder: updateOrder),
              AddBookTab(
                onAddBook: (book) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('تمت إضافة ${book.name} (تجريبي)')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
