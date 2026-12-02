
import 'package:flutter/material.dart';
import 'package:lesson701m/home_page.dart';

class OtpPage extends StatefulWidget{
  final String phoneNumber;

  const OtpPage({required this.phoneNumber});

  @override
  State<StatefulWidget> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Подтверждение номера"),
      ),
      body: ListView(
        children: [
          Icon(
            Icons.sms_outlined,
            size: 80,
            color: Colors.deepPurple,
          ),
          SizedBox(height: 25),
          Text(
          "Введите код из SMS",
          textAlign: .center,
          ),
          Text(
            widget.phoneNumber,
            textAlign: .center,
          ),
          SizedBox(height: 25),
          TextField(
            decoration: InputDecoration(
              hintText: "Введите код",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 30),
          ElevatedButton(onPressed: onConfirmTap, child: Text("Подтвердить"))
        ],
      ),
    );
  }

  void onConfirmTap() {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => MyHomePage(title: "")));
  }
}