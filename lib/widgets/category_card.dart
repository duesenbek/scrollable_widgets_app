import 'package:flutter/material.dart';
class CategoryCard extends StatelessWidget {
    final String title;
    
    
    CategoryCard({
        required this.title,
    });

    @override
    Widget build(BuildContext context) {
        return Container(
            child: Padding(
               padding: EdgeInsets.all(12),
               child: Text(title, style: TextStyle(color: Colors.white)),
            ),
        );
    }
}