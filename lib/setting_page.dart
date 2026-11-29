import 'package:flutter/material.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key, required this.title});

  final String title;

  @override
  State<SettingPage> createState() {
    print("Setting Page createState");
    return _SettingsPageState();
  }
}

class _SettingsPageState extends State<SettingPage> {
  bool isDarkTheme = false;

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
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Expanded(
            child: Container(
              child: Row(
                children: [
                  Text("Темная тема", style: TextStyle(color: isDarkTheme ? Colors.white : Colors.black)),
                  Switch(value: isDarkTheme, onChanged: (_) => onChangeColor()),
                ],
              ),
              color: isDarkTheme ? Colors.black : Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    print("Setting Page dispose");
  }

  void onChangeColor() {
    setState(() {
      isDarkTheme = !isDarkTheme;
    });

    print("isDarkTheme: $isDarkTheme");
  }
}
