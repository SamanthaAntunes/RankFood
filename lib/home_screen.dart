import 'package:flutter/material.dart';
import 'package:rank/restaurante_card.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> restaurants = [
    {
      'name': 'Sushi Garden',
      'type': 'Restaurante Japonês',
      'location': '-23.96367, -46.34445',
      'image': 'https://images.unsplash.com/photo-1553621042-f6e147245754',
      'rating': 4.5,
    },
    {
      'name': 'Pizzaria Massenaria',
      'type': 'Restaurante e Pizzaria',
      'location': '-23.95993, -46.33431',
      'image': 'https://images.unsplash.com/photo-1601924638867-3ec4f457eb81?auto=format&fit=crop&w=800&q=80',
      'rating': 4.8,
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4B0E0E),
      appBar: AppBar(
        backgroundColor: Color(0xFF4B0E0E),
        elevation: 0,
        title: Text('Restaurantes Visitados'),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.person)),
        ],
      ),
      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final item = restaurants[index];
          return RestaurantCard(
            name: item['name'],
            type: item['type'],
            location: item['location'],
            imageUrl: item['image'],
            rating: item['rating'],
          );
        },
      ),
    );
  }
}
