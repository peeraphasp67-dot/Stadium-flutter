class Stadium {
  final int id;
  final String name;
  final String detail;
  final String coverimage;
  final String location;
  final String rating;

  Stadium({
    required this.id,
    required this.name,
    required this.detail,
    required this.coverimage,
    required this.location,
    required this.rating,
  });

  factory Stadium.fromJson(Map<String, dynamic> json) {
    return Stadium(
      id: json['id'],
      name: json['name'] ?? '',
      detail: json['detail'] ?? '',
      coverimage: json['coverimage'] ?? '',
      location: json['location'] ?? '',
      rating: json['rating']?.toString() ?? '0.0',
    );
  }
}