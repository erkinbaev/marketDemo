
import 'package:flutter/material.dart';

class AgreementPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body: Center(
      child: ElevatedButton(onPressed: () => onAcceptTap(context), child: Text("Принять")),
    ),
   );
  }

  void onAcceptTap(BuildContext context) {
    Navigator.of(context).pop(true);
  }
}