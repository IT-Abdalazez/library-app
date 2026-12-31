// import 'package:flutter/material.dart';

// import '../../widgets/auth_widgets.dart';
// import 'cart.dart';
// import 'my_orders_screen.dart';

// class OrderRequestScreen extends StatefulWidget {
//   final String bookTitle;

//   OrderRequestScreen({super.key, required this.bookTitle});

//   @override
//   State<OrderRequestScreen> createState() => OrderRequestScreenState();
// }

// class OrderRequestScreenState extends State<OrderRequestScreen> {
//   final location = TextEditingController();
//   final payment = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     if (!cart.contains(widget.bookTitle)) {
//       cart.add(widget.bookTitle);
//     }
//   }

//   String formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year}';
//   }

//   void showMessage(String text) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
//   }

//   void pickDate(String book) async {
//     DateTime tomorrow = DateTime.now().add(Duration(days: 1));
//     DateTime? date = await showDatePicker(
//       context: context,
//       initialDate: tomorrow,
//       firstDate: tomorrow,
//       lastDate: tomorrow.add(Duration(days: 60)),
//     );
//     if (date != null) {
//       setState(() {
//         dates[book] = date;
//       });
//     }
//   }

//   void sendOrder() {
//     if (cart.isEmpty) {
//       showMessage('السلة فارغة');
//     } else if (cart.any((book) => dates[book] == null)) {
//       showMessage('حدّد تاريخ الإرجاع لكل كتاب');
//     } else if (location.text.isEmpty || payment.text.isEmpty) {
//       showMessage('ضع العنوان ومعلومات الدفع');
//     } else {
//       String books = '';
//       for (String book in cart) {
//         books += '$book (الإرجاع ${formatDate(dates[book]!)})\n';
//       }
//       orders.add({'books': books.trim(), 'status': 'قيد التحضير'});
//       cart.clear();
//       dates.clear();
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => MyOrdersScreen()),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(title: Text('سلة الاستعارة')),
//         body: SingleChildScrollView(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             children: [
//               for (String book in cart)
//                 Card(
//                   child: ListTile(
//                     title: Text(book),
//                     subtitle: Text(
//                       dates[book] == null
//                           ? 'اكبس لتحدد تاريخ الإرجاع'
//                           : 'الإرجاع: ${formatDate(dates[book]!)}',
//                     ),
//                     onTap: () {
//                       pickDate(book);
//                     },
//                     trailing: IconButton(
//                       icon: Icon(Icons.close),
//                       onPressed: () {
//                         setState(() {
//                           cart.remove(book);
//                           dates.remove(book);
//                         });
//                       },
//                     ),
//                   ),
//                 ),
//               TextButton(
//                 onPressed: () {
//                   Navigator.popUntil(context, (route) => route.isFirst);
//                 },
//                 child: Text('إضافة كتاب آخر', style: TextStyle(color: black)),
//               ),
//               TextField(
//                 controller: location,
//                 style: TextStyle(color: Colors.black),
//                 decoration: InputDecoration(
//                   labelText: 'العنوان',
//                   prefixIcon: Icon(Icons.location_on),
//                 ),
//               ),
//               SizedBox(height: 14),
//               TextField(
//                 controller: payment,
//                 style: TextStyle(color: Colors.black),
//                 decoration: InputDecoration(
//                   labelText: 'معلومات الدفع',
//                   prefixIcon: Icon(Icons.payment),
//                 ),
//               ),
//               SizedBox(height: 24),
//               authButton('إرسال الطلب', false, sendOrder),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
