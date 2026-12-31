import 'package:flutter/material.dart';
import '../../widgets/auth_widgets.dart';
import 'cart.dart';
import 'my_orders_screen.dart';

class CartScreen extends StatefulWidget {
  CartScreen({super.key});

  @override
  State<CartScreen> createState() => CartScreenState();
}

class CartScreenState extends State<CartScreen> {
  final location = TextEditingController();
  final payment = TextEditingController();

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void pickDate(String book) async {
    DateTime tomorrow = DateTime.now().add(Duration(days: 1));
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: tomorrow,
      firstDate: tomorrow,
      lastDate: tomorrow.add(Duration(days: 60)),
    );
    if (date != null) {
      setState(() {
        dates[book] = date;
      });
    }
  }

  void sendOrder() {
    if (cart.any((book) => dates[book] == null)) {
      showMessage('حدّد تاريخ الإرجاع لكل كتاب');
    } else if (location.text.isEmpty || payment.text.isEmpty) {
      showMessage('عبّي العنوان ومعلومات الدفع');
    } else {
      String books = '';
      for (String book in cart) {
        books += '$book (الإرجاع ${formatDate(dates[book]!)})\n';
      }
      orders.add({'books': books.trim(), 'status': 'قيد التحضير'});
      setState(() {
        cart.clear();
        dates.clear();
      });
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MyOrdersScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (cart.isEmpty) {
      return Center(child: Text('السلة فاضية'));
    }
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          for (String book in cart)
            Card(
              elevation: 0,
              child: ListTile(
                title: Text(book),
                subtitle: Text(
                  dates[book] == null
                      ? 'اكبس لتحدد تاريخ الإرجاع'
                      : 'الإرجاع: ${formatDate(dates[book]!)}',
                ),
                onTap: () {
                  pickDate(book);
                },
                trailing: IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () {
                    setState(() {
                      cart.remove(book);
                      dates.remove(book);
                    });
                  },
                ),
              ),
            ),
          SizedBox(height: 14),
          TextField(
            controller: location,
            decoration: InputDecoration(
              labelText: 'العنوان',
              prefixIcon: Icon(Icons.location_on),
            ),
          ),
          SizedBox(height: 14),
          TextField(
            controller: payment,
            decoration: InputDecoration(
              labelText: 'معلومات الدفع',
              prefixIcon: Icon(Icons.payment),
            ),
          ),
          SizedBox(height: 24),
          authButton('إرسال الطلب', false, sendOrder),
        ],
      ),
    );
  }
}