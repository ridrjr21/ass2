class CommentModel {
  int? id;
  int filmId;
  String username;
  String comment;
  String createdAt;

  CommentModel({
    this.id,
    required this.filmId,
    required this.username,
    required this.comment,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'film_id': filmId,
      'username': username,
      'comment': comment,
      'created_at': createdAt,
    };
  }

  factory CommentModel.fromMap(Map<String, dynamic> map) {
    return CommentModel(
      id: map['id'],
      filmId: map['film_id'],
      username: map['username'],
      comment: map['comment'],
      createdAt: map['created_at'],
    );
  }
}