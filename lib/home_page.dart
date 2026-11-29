import 'package:flutter/material.dart';
import 'package:lesson701m/setting_page.dart';

//StateFulWidget - экран с состоянием
//StateFulWidget имеет жизненный цикл

//StateLessWidget - экран без состояния

class MyHomePage extends StatefulWidget { 
  const MyHomePage({super.key, required this.title});

  final String title;

//Создать состояние (выделяет память для экрана) 
//Срабатывает 1 раз
  @override
  State<MyHomePage> createState() {
    print("Home Page createState");
    return _MyHomePageState();
  }
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  //Инициализировать состояние (готовим данные для прорисовки)
  //Срабатывает 1 раз
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("Home Page initState");
    //подгрузить данные с Сервера, c локального хранилища
    //инициалировать свойства класа
    //запускать таймеры, анимации
  }

//Прорисовка интерфейса с готовыми данными
//Срабатывает много раз, если нужно обновить данные
  @override
  Widget build(BuildContext context) {
    print("Home Page build");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [IconButton(onPressed: onSettingsTap, icon: Icon(Icons.settings))],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  //уничтожает экран
  //срабатывает 1 раз
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    print("Home Page dispose");
    //отключить фоновые задачи: таймеры, анимации и т.д
    //отключить контроллеры 
    //отключить стримы (внешние события)
  }

  void onSettingsTap() {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => SettingPage(title: "Настройки")));
  }
}
