class Movie {
  final int id;
  final String image;
  final String title;
  final double price;
  final String? description;

  Movie({
    required this.id,
    required this.image,
    required this.title,
    required this.price,
    this.description,
  });

factory Movie.fromJson(Map<String, dynamic> json) {
  return Movie(
    id: int.tryParse(json['id'].toString()) ?? 0, // safely convert String or int
    image: json['image'],
    title: json['title'],
    price: (json['price'] as num).toDouble(),
    description: json['description'],
  );
}

}
