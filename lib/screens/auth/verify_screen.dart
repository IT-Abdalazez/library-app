import 'package:flutter/material.dart';

import '../../widgets/auth_widgets.dart';

class VerifyScreen extends StatefulWidget {
  final String phone;

  VerifyScreen({super.key, required this.phone});

  @override
  State<VerifyScreen> createState() => VerifyScreenState();
}

class VerifyScreenState extends State<VerifyScreen> {
  final code = TextEditingController();
  String? error;

  void verify() {
    if (code.text != '123456') {
      setState(() {
        error = 'الرمز غلط';
      });
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('تم تأكيد رقمك، سجّل دخولك')));
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return authBackground(
      context,
      Column(
        children: [
          Text('تأكيد الرقم', style: TextStyle(color: paper, fontSize: 30)),

          SizedBox(height: 14),

          Text(
            'دخّل الرمز المرسل إلى ${widget.phone}',
            style: TextStyle(color: paper),
          ),
          SizedBox(height: 24),
          TextField(
            controller: code,
            keyboardType: TextInputType.number,
            maxLength: 6,
            textAlign: TextAlign.center,
            style: TextStyle(color: paper, fontSize: 24),
            decoration: authField(
              'رمز التحقق',
              Icons.sms,
            ).copyWith(errorText: error),
          ),
          SizedBox(height: 14),
          authButton('تأكيد', false, verify),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('تعديل الرقم', style: TextStyle(color: paper)),
          ),
        ],
      ),
    );
  }
}
