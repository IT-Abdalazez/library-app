import 'package:flutter/material.dart';
import 'auth_widgets.dart';

class OrderRequestScreen extends StatefulWidget {
  OrderRequestScreen({super.key});

  @override
  State<OrderRequestScreen> createState() => OrderRequestScreenState();
}

class OrderRequestScreenState extends State<OrderRequestScreen> {
  List<String> books = ['الأيام', 'موسم الهجرة إلى الشمال'];
  Map<String, DateTime> dates = {};
  final location = TextEditingController();
  final payment = TextEditingController();

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void pickDate(String book) async {
    DateTime tomorrow = DateTime.now().add(Duration(days: 1));
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: dates[book] ?? tomorrow,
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
    if (books.isEmpty) {
      showMessage('ما في كتب بالطلب');
    } else if (books.any((book) => dates[book] == null)) {
      showMessage('حدّد تاريخ الإرجاع لكل كتاب');
    } else if (location.text.isEmpty || payment.text.isEmpty) {
      showMessage('عبّي العنوان ومعلومات الدفع');
    } else {
      showMessage('انبعت طلبك، بانتظار الموافقة');
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ink,
        appBar: AppBar(
          title: Text('طلب استعارة'),
          backgroundColor: ink,
          foregroundColor: paper,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              for (String book in books)
                Card(
                  child: ListTile(
                    title: Text(book),
                    subtitle: Text(
                      dates[book] == null
                          ? 'اكبس لتحدد تاريخ الإرجاع'
                          : 'الإرجاع: ${dates[book]!.day}/${dates[book]!.month}/${dates[book]!.year}',
                    ),
                    onTap: () {
                      pickDate(book);
                    },
                    trailing: IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () {
                        setState(() {
                          books.remove(book);
                        });
                      },
                    ),
                  ),
                ),
              SizedBox(height: 14),
              TextField(
                controller: location,
                style: TextStyle(color: paper),
                decoration: authField('العنوان', Icons.location_on),
              ),
              SizedBox(height: 14),
              TextField(
                controller: payment,
                style: TextStyle(color: paper),
                decoration: authField('معلومات الدفع', Icons.payment),
              ),
              SizedBox(height: 24),
              authButton('إرسال الطلب', false, sendOrder),
            ],
          ),
        ),
      ),
    );
  }
}