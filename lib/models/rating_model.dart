class RatingModel {
  int? id;
  int filmId;
  String username;
  double rating;

  RatingModel({
    this.id,
    required this.filmId,
    required this.username,
    required this.rating,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'film_id': filmId,
      'username': username,
      'rating': rating,
    };
  }

  factory RatingModel.fromMap(Map<String, dynamic> map) {
    return RatingModel(
      id: map['id'],
      filmId: map['film_id'],
      username: map['username'],
      rating: map['rating'],
    );
  }
}