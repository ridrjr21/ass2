import '../models/comment_model.dart';
import 'database_helper.dart';

class CommentService {

  Future<void> insertComment(CommentModel comment) async {
    final db = await DatabaseHelper.getDatabase();

    await db.insert(
      'comments',
      comment.toMap(),
    );
  }

  Future<List<CommentModel>> getComments(int filmId) async {
    final db = await DatabaseHelper.getDatabase();

    final maps = await db.query(
      'comments',
      where: 'film_id = ?',
      whereArgs: [filmId],
      orderBy: 'id DESC',
    );

    return maps.map((e) => CommentModel.fromMap(e)).toList();
  }

  Future<void> updateComment(CommentModel comment) async {
    final db = await DatabaseHelper.getDatabase();

    await db.update(
      'comments',
      comment.toMap(),
      where: 'id = ?',
      whereArgs: [comment.id],
    );
  }

  Future<void> deleteComment(int id) async {
    final db = await DatabaseHelper.getDatabase();

    await db.delete(
      'comments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}