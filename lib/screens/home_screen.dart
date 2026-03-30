import 'package:flutter/material.dart';
import '../data/place_service.dart';
import '../widgets/place_card.dart';
import '../widgets/category_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kazakhstan Travel App'),
      ),

      body: FutureBuilder<List<Map<String, String>>>(
        future: PlaceService().getPlaces(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final places = snapshot.data!;

          return ListView(
            children: [
              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    CategoryCard(title: 'Nature'),
                    CategoryCard(title: 'Mountains'),
                    CategoryCard(title: 'Lakes'),
                    CategoryCard(title: 'Canyons'),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.all(10),
                child: Text(
                  "Featured Places",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: places.map((place) {
                    return Container(
                      width: 160,
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            place['image']!,
                            fit: BoxFit.cover,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Colors.transparent, Colors.black54],
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: EdgeInsets.all(8),
                              child: Text(
                                place['title']!,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),

              ...places.map((place) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(place: place),
                      ),
                    );
                  },
                  child: PlaceCard(
                    title: place['title']!,
                    description: place['description']!,
                    image: place['image']!,
                  ),
                );
              }).toList()

            ],
          );
        },
      ),
    );
  }
}