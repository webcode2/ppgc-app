import 'package:flutter/material.dart';

class PropertyCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final Map<String, int> roomsAndToilet;
  final String price;

  const PropertyCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.roomsAndToilet,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            imageUrl,
            width: 70,
            height: 70,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.image_not_supported, size: 60);
            },
          ),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              price,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: Colors.green,
              ),
            ),
            Row(
              children: [
                Icon(Icons.bed_rounded, color: Colors.black38),
                SizedBox(width: 5),

                Text(
                  roomsAndToilet["bedroom"].toString(),
                  style: TextStyle(fontSize: 13, color: Colors.black38),
                ),
                SizedBox(width: 2),
                Text(
                  "Bedrooms",
                  style: TextStyle(fontSize: 13, color: Colors.black38),
                ),

                SizedBox(width: 5),
                Icon(Icons.shower_sharp, color: Colors.black38),
                Text(
                  roomsAndToilet["toilet"].toString(),
                  style: TextStyle(fontSize: 13, color: Colors.black38),
                ),
                SizedBox(width: 2),
                Text(
                  "Bathroom",
                  style: TextStyle(fontSize: 13, color: Colors.black38),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
