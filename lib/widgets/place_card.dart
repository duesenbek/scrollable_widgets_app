import 'package:flutter/material.dart';

class PlaceCard extends StatelessWidget {
  final String title;
  final String description;
  final String image;

  const PlaceCard({
    super.key,
    required this.title,
    required this.description,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(  
            image,
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
         
         ListTile(
            title: Text(title),
            subtitle: Text(description),
          ),
        ],  
      ),
    );  
          
  
  }
}