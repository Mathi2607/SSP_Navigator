class RoutePoint {
  final double lat;
  final double lng;

  RoutePoint({required this.lat, required this.lng});

  factory RoutePoint.fromJson(Map<String, dynamic> json) {
    return RoutePoint(
      lat: json['lat'],
      lng: json['lng'],
    );
  }

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lng': lng,
      };
}

class SectionRoute {
  final int sectionId;
  final String name;
  final double destLat;
  final double destLng;
  final List<RoutePoint> route;

  SectionRoute({
    required this.sectionId,
    required this.name,
    required this.destLat,
    required this.destLng,
    required this.route,
  });

  factory SectionRoute.fromJson(Map<String, dynamic> json) {
    return SectionRoute(
      sectionId: json['sectionId'],
      name: json['name'],
      destLat: json['destination']['lat'],
      destLng: json['destination']['lng'],
      route:
          (json['route'] as List).map((p) => RoutePoint.fromJson(p)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'sectionId': sectionId,
        'name': name,
        'destination': {'lat': destLat, 'lng': destLng},
        'route': route.map((r) => r.toJson()).toList(),
      };
}

class Section {
  final int id;
  final String name;
  final double lat;
  final double lng;

  Section({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
  });
}
