import 'package:flutter/material.dart';

class RestaurantCard extends StatelessWidget {
  final String name;
  final String type;
  final String location;
  final String imageUrl;
  final double rating;

  const RestaurantCard({
    required this.name,
    required this.type,
    required this.location,
    required this.imageUrl,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF661111),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(imageUrl, height: 150, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                Text(type, style: TextStyle(color: Colors.white70)),
                Text(location, style: TextStyle(color: Colors.white54, fontSize: 12)),
                SizedBox(height: 6),
                Row(
                  children: List.generate(5, (i) {
                    return Icon(Icons.star,
                        color: i < rating.round() ? Colors.amber : Colors.grey, size: 18);
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
