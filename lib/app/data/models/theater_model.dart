class TheaterModel {
  int? id;
  String name;
  String city;
  double latitude;
  double longitude;

  TheaterModel({
    this.id,
    required this.name,
    required this.city,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory TheaterModel.fromMap(Map<String, dynamic> map) {
    return TheaterModel(
      id: map['id'],
      name: map['name'],
      city: map['city'],
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }
}
