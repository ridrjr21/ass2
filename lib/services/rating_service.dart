import '../models/rating_model.dart';
import 'database_helper.dart';

class RatingService {

  Future<void> addOrUpdateRating(
    RatingModel rating,
  ) async {

    final db =
        await DatabaseHelper
            .getDatabase();

    await db.delete(

      'ratings',

      where:
          'film_id = ? AND username = ?',

      whereArgs: [
        rating.filmId,
        rating.username,
      ],
    );

    await db.insert(
      'ratings',
      rating.toMap(),
    );
  }

  Future<void> deleteRating(

    int filmId,
    String username,

  ) async {

    final db =
        await DatabaseHelper
            .getDatabase();

    await db.delete(

      'ratings',

      where:
          'film_id = ? AND username = ?',

      whereArgs: [
        filmId,
        username,
      ],
    );
  }

  Future<double> getAverageRating(
    int filmId,
  ) async {

    final db =
        await DatabaseHelper
            .getDatabase();

    final result =
        await db.rawQuery('''

      SELECT AVG(rating)
      as average

      FROM ratings

      WHERE film_id = ?

    ''', [filmId]);

    return (result.first['average']
            as num?)
            ?.toDouble() ??
        0.0;
  }

  Future<double?> getUserRating(

    int filmId,
    String username,

  ) async {

    final db =
        await DatabaseHelper
            .getDatabase();

    final result = await db.query(

      'ratings',

      where:
          'film_id = ? AND username = ?',

      whereArgs: [
        filmId,
        username,
      ],
    );

    if (result.isNotEmpty) {

      return (result.first['rating']
              as num)
          .toDouble();
    }

    return null;
  }
}