
import 'package:flutter/material.dart';
import 'package:lesson701m/agreement_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key, required this.title});

  final String title;

  @override
  State<AuthPage> createState() {
    print("Setting Page createState");
    return _AuthPageState();
  }
}

class _AuthPageState extends State<AuthPage> {
  bool isAgreementAccepted = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("Setting Page initState");
  }

  @override
  Widget build(BuildContext context) {
    print("Setting Page build");
    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            Colors.white, //if (isDarkTheme == true) {Colors.black} else {}
        title: Text(widget.title),
      ),
      body:Center(
        child: Column(
        mainAxisAlignment: .center,
        children: [
          Row(children: [
            Container(width: 100, height: 100, child: Text("+996")),
            Container(width: 300, height: 100, child: TextField(decoration: InputDecoration(
              labelText: "Введите номер телефона",
              hintText: "000000000",
              border: OutlineInputBorder()
            )),
            )
          ],),
          SizedBox(height: 30),
          Row(
            children: [
               Checkbox(value: isAgreementAccepted, onChanged: (_) => onChangeAgreement()),
               GestureDetector(
                child: Text("Условия пользовательского соглашения"),
                onTap: onAgreementTap,
               )
               
            ],
          ),
          SizedBox(height: 30),
          ElevatedButton(onPressed: () => onAgreementTap(), child: Text("Войти"))
        ],
      )
    )
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    print("Setting Page dispose");
  }

   void onAgreementTap() async {
    final result = await Navigator.of(context).push(MaterialPageRoute(builder: (_) => AgreementPage()));
    if (result != null) {
      
      setState(() {
        isAgreementAccepted = result;
      });
    }
  }

  void onChangeAgreement() {
    setState(() {
      isAgreementAccepted = !isAgreementAccepted;
    });
  }
}
