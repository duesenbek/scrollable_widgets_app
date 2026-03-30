class PlaceService {

  Future<List<Map<String, String>>> getPlaces() async {

    await Future.delayed(Duration(seconds: 2));

    return [
      {
        "title": "Charyn Canyon",
        "description": "Beautiful canyon in Almaty region",
        "image": "https://loremflickr.com/400/300/canyon,rocks"
      },
      {
        "title": "Kolsai Lakes",
        "description": "Amazing mountain lakes of Kazakhstan",
        "image": "https://loremflickr.com/400/300/mountain,lake"
      },
      {
        "title": "Burabay",
        "description": "National nature park",
        "image": "https://loremflickr.com/400/300/forest,nature,park"
      }
    ];
  }
}