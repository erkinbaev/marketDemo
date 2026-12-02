import 'package:flutter/material.dart';
import 'package:lesson701m/product.dart';

class ProductPage extends StatelessWidget {

  Product product;

  ProductPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.all(20),
        child: Container(
          padding: EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                product.imageUrl,
                width: double.infinity,
                height: 180,
                fit: .contain,
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    product.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: .bold,
                      color: Colors.blueGrey,
                    ),
                  ),
                  Icon(Icons.favorite, color: Colors.red),
                ],
              ),
              SizedBox(height: 20),
              Text(product.description),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${product.price}",
                    style: TextStyle(fontSize: 20, fontWeight: .bold),
                  ),
                  ElevatedButton(
                    onPressed: () => (),
                    child: Text('Добавить в корзину'),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
  }
}
