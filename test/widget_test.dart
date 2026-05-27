import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Карточка товара'),
        ),
        body: Center(
          child: ProductCard(),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.red, width: 1.5),
      ),
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Видеокарта NVIDIA RTX 4070',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Image.asset(
            'assets/images/gpu.jpg',
            height: 150,
            width: 500,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(8),
            color: Colors.grey[100],
            child: Text(
              '12GB GDDR6X, трассировка лучей, DLSS 3. Идеальна для игр в 4K.',
            ),
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '64 999 ₽',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
              ),
              Row(
                children: [
                  Icon(Icons.star, size: 18, color: Colors.amber),
                  SizedBox(width: 4),
                  Text('4.9'),
                  SizedBox(width: 4),
                  Text('(345)', style: TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
