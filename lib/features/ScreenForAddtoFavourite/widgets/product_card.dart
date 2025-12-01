import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final int rating;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              image,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 8),

          // TITLE
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),

          const SizedBox(height: 4),

          // PRICE
          Text(
            price,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),

          const SizedBox(height: 4),

          // RATING
          Row(
            children: [
              const Icon(Icons.star, color: Colors.green, size: 16),
              const Icon(Icons.star, color: Colors.green, size: 16),
              const Icon(Icons.star, color: Colors.green, size: 16),
              const Icon(Icons.star, color: Colors.green, size: 16),
              const Icon(Icons.star_half, color: Colors.green, size: 16),
              const SizedBox(width: 6),
              Text("($rating)"),
            ],
          ),
        ],
      ),
    );
  }
}
