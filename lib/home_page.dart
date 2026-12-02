import 'package:flutter/material.dart';
import 'package:lesson701m/category.dart';
import 'package:lesson701m/product.dart';
import 'package:lesson701m/product_card.dart';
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
  
  List<Category> categoryList = [
    Category(name: "Все", icon: Icons.grid_view_rounded),
    Category(name: "Обувь", icon: Icons.directions_walk),
    Category(name: "Одежда", icon: Icons.checkroom),
    Category(name: "Аксессуары", icon: Icons.watch),
    Category(name: "Электроника", icon: Icons.headphones),
    Category(name: "Спорт", icon: Icons.fitness_center),
    ];

  List<Product> productList = [
    Product(
      title: "Кроссовки nike", 
      imageUrl: "https://static.nike.com/a/images/t_web_pdp_936_v2/f_auto,u_9ddf04c7-2a9a-4d76-add1-d15af8f0263d,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/b7dc027d-467c-4081-a323-fcfb9dbdc577/NIKE+AIR+MAX+PLUS.png", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 7000
      ),
      Product(
      title: "Часы G-Shock", 
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvleJdfxnHG7AFvLuyuYvp7I0in45i_4TsilAUofB_q2CRJm3X9KifpLA&s=10", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 12000
      ),
      Product(
      title: "Iphone 18 pro max", 
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvp6Pd2g-4A7xC4cal3qtLizAcrQYj-20QpH6eWY0T2e-wkCvOyjYvpRDV&s=10", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 140000
      ),
      Product(
      title: "Кроссовки nike", 
      imageUrl: "https://static.nike.com/a/images/t_web_pdp_936_v2/f_auto,u_9ddf04c7-2a9a-4d76-add1-d15af8f0263d,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/b7dc027d-467c-4081-a323-fcfb9dbdc577/NIKE+AIR+MAX+PLUS.png", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 7000
      ),
      Product(
      title: "Часы G-Shock", 
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvleJdfxnHG7AFvLuyuYvp7I0in45i_4TsilAUofB_q2CRJm3X9KifpLA&s=10", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 12000
      ),
      Product(
      title: "Iphone 18 pro max", 
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvp6Pd2g-4A7xC4cal3qtLizAcrQYj-20QpH6eWY0T2e-wkCvOyjYvpRDV&s=10", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 140000
      ),
      Product(
      title: "Кроссовки nike", 
      imageUrl: "https://static.nike.com/a/images/t_web_pdp_936_v2/f_auto,u_9ddf04c7-2a9a-4d76-add1-d15af8f0263d,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/b7dc027d-467c-4081-a323-fcfb9dbdc577/NIKE+AIR+MAX+PLUS.png", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 7000
      ),
      Product(
      title: "Часы G-Shock", 
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvleJdfxnHG7AFvLuyuYvp7I0in45i_4TsilAUofB_q2CRJm3X9KifpLA&s=10", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 12000
      ),
      Product(
      title: "Iphone 18 pro max", 
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvp6Pd2g-4A7xC4cal3qtLizAcrQYj-20QpH6eWY0T2e-wkCvOyjYvpRDV&s=10", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 140000
      ),
      Product(
      title: "Кроссовки nike", 
      imageUrl: "https://static.nike.com/a/images/t_web_pdp_936_v2/f_auto,u_9ddf04c7-2a9a-4d76-add1-d15af8f0263d,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/b7dc027d-467c-4081-a323-fcfb9dbdc577/NIKE+AIR+MAX+PLUS.png", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 7000
      ),
      Product(
      title: "Часы G-Shock", 
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvleJdfxnHG7AFvLuyuYvp7I0in45i_4TsilAUofB_q2CRJm3X9KifpLA&s=10", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 12000
      ),
      Product(
      title: "Iphone 18 pro max", 
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvp6Pd2g-4A7xC4cal3qtLizAcrQYj-20QpH6eWY0T2e-wkCvOyjYvpRDV&s=10", 
      description: "Самый лучший товар в мире", 
      isFavourite: false, 
      price: 140000
      )
  ];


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
      body: Column(
          mainAxisAlignment: .center,
          children: [
            SizedBox(height: 20),
            Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Поиск товаров...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            )),
            SizedBox(height: 30),
            SizedBox(height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categoryList.length,
                itemBuilder: (context, index) {
                
                Category category = categoryList[index];
                
                return SizedBox(
                  width: 100,
                  child: Column(
                    children: [
                      Card(
                        margin: EdgeInsets.zero,
                        child: SizedBox(
                          width: 75,
                          height: 75,
                          child: Icon(category.icon, size: 35),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        category.name,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.deepPurple
                        ),
                        )
                    ],
                  ),
                );
              }),
            ),
          
          Text("Список товаров"),
           Expanded(
            child: GridView.builder(
              itemCount: productList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.9,
              ),
              itemBuilder: (context, index) {
                Product product = productList[index];
                return ProductPage(product: product);
              },
            ),
          ),
          ],
        ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => (),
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
