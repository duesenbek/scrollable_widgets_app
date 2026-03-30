import 'package:flutter/material.dart';

class SliverScreen extends StatelessWidget {
  const SliverScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final width = MediaQuery.of(context).size.width;

    final places = [
      {"title": "Almaty", "image": "https://loremflickr.com/300/300/almaty,city"},
      {"title": "Astana", "image": "https://loremflickr.com/300/300/astana,city"},
      {"title": "Shymbulak", "image": "https://loremflickr.com/300/300/ski,resort,mountain"},
      {"title": "Big Almaty Lake", "image": "https://loremflickr.com/300/300/mountain,lake"},
      {"title": "Turkistan", "image": "https://loremflickr.com/300/300/mosque,ancient"},
      {"title": "Aktau Mountains", "image": "https://loremflickr.com/300/300/colorful,mountains"},
      {"title": "Singing Dunes", "image": "https://loremflickr.com/300/300/sand,dunes,desert"},
      {"title": "Kaindy Lake", "image": "https://loremflickr.com/300/300/forest,lake"},
      {"title": "Medeu", "image": "https://loremflickr.com/300/300/ice,skating,rink"},
      {"title": "Baikonur", "image": "https://loremflickr.com/300/300/rocket,space"},
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [

          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text("Explore Kazakhstan"),
              background: Image.network(
                "https://loremflickr.com/800/400/kazakhstan,landscape",
                fit: BoxFit.cover,
              ),
            ),
          ),

          SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Card(
                  clipBehavior: Clip.hardEdge,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        places[index]["image"]!,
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
                            places[index]["title"]!,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
              childCount: places.length,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: width > 600 ? 3 : 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
          )

        ],
      ),
    );
  }
}