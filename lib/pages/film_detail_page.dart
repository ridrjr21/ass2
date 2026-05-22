import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/comment_model.dart';
import '../models/rating_model.dart';

import '../services/comment_service.dart';
import '../services/rating_service.dart';

import '../widgets/comment_card.dart';
import '../widgets/rating_circle.dart';

class FilmDetailPage extends StatefulWidget {
  const FilmDetailPage({super.key});

  @override
  State<FilmDetailPage> createState() =>
      _FilmDetailPageState();
}

class _FilmDetailPageState
    extends State<FilmDetailPage> {

  final CommentService commentService =
      CommentService();

  final RatingService ratingService =
      RatingService();

  final TextEditingController
      commentController =
      TextEditingController();

  List<CommentModel> comments = [];

  double averageRating = 0;

  bool hasRated = false;

  double myRating = 0;

  final int filmId = 1;

  @override
  void initState() {
    super.initState();

    loadComments();
    loadRating();
  }

  Future<void> loadComments() async {

    comments =
        await commentService
            .getComments(filmId);

    setState(() {});
  }

  Future<void> loadRating() async {

    SharedPreferences prefs =
        await SharedPreferences
            .getInstance();

    String username =
        prefs.getString('username') ??
            'Guest';

    averageRating =
        await ratingService
            .getAverageRating(filmId);

    double? userRating =
        await ratingService
            .getUserRating(
      filmId,
      username,
    );

    if (userRating != null) {

      hasRated = true;

      myRating = userRating;

    } else {

      hasRated = false;

      myRating = 0;
    }

    setState(() {});
  }

  Future<void> addComment() async {

    if (commentController.text
        .trim()
        .isEmpty) {
      return;
    }

    SharedPreferences prefs =
        await SharedPreferences
            .getInstance();

    String username =
        prefs.getString('username') ??
            'Guest';

    await commentService.insertComment(

      CommentModel(
        filmId: filmId,
        username: username,
        comment:
            commentController.text,
        createdAt:
            DateTime.now().toString(),
      ),
    );

    commentController.clear();

    await loadComments();

    showSnack(
      "Comment added",
      Colors.green,
    );
  }

  Future<void> editComment(
    CommentModel comment,
  ) async {

    TextEditingController
        editController =
        TextEditingController(
      text: comment.comment,
    );

    await showDialog(

      context: context,

      builder: (_) {

        return AlertDialog(

          backgroundColor:
              const Color(0xff1E1E1E),

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              18,
            ),
          ),

          title:
              const Text(

            "Edit Comment",

            style: TextStyle(
              color: Colors.white,
            ),
          ),

          content: TextField(

            controller:
                editController,

            maxLines: 3,

            style:
                const TextStyle(
              color:
                  Colors.white,
            ),

            decoration:
                InputDecoration(

              filled: true,

              fillColor:
                  Colors.black26,

              border:
                  OutlineInputBorder(

                borderRadius:
                    BorderRadius.circular(
                  14,
                ),
              ),
            ),
          ),

          actions: [

            TextButton(

              onPressed: () {
                Navigator.pop(
                    context);
              },

              child:
                  const Text(
                "Cancel",
              ),
            ),

            ElevatedButton(

              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.red,
              ),

              onPressed:
                  () async {

                await commentService
                    .updateComment(

                  CommentModel(
                    id: comment.id,
                    filmId:
                        comment
                            .filmId,
                    username:
                        comment
                            .username,
                    comment:
                        editController
                            .text,
                    createdAt:
                        comment
                            .createdAt,
                  ),
                );

                Navigator.pop(
                    context);

                await loadComments();

                showSnack(
                  "Comment updated",
                  Colors.orange,
                );
              },

              child:
                  const Text(
                "Save",
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> deleteRating()
  async {

    SharedPreferences prefs =
        await SharedPreferences
            .getInstance();

    String username =
        prefs.getString('username') ??
            'Guest';

    await ratingService
        .deleteRating(
      filmId,
      username,
    );

    await loadRating();

    showSnack(
      "Rating deleted",
      Colors.red,
    );
  }

  Future<void> showRatingDialog()
  async {

    double currentRating =
        myRating == 0
            ? 3
            : myRating;

    await showDialog(

      context: context,

      builder: (_) {

        return StatefulBuilder(

          builder:
              (
            context,
            setModalState,
          ) {

            return AlertDialog(

              backgroundColor:
                  const Color(
                0xff1E1E1E,
              ),

              shape:
                  RoundedRectangleBorder(

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              title:
                  const Text(

                "Edit Rating",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              content: Column(

                mainAxisSize:
                    MainAxisSize.min,

                children: [

                  Text(

                    currentRating
                        .toStringAsFixed(
                      1,
                    ),

                    style:
                        const TextStyle(

                      color:
                          Colors.amber,

                      fontSize: 38,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 20),

                  RatingBar.builder(

                    initialRating:
                        currentRating,

                    minRating: 1,

                    allowHalfRating:
                        true,

                    itemCount: 5,

                    unratedColor:
                        Colors.white24,

                    itemBuilder:
                        (
                      context,
                      _,
                    ) {

                      return const Icon(

                        Icons.star,

                        color:
                            Colors.amber,
                      );
                    },

                    onRatingUpdate:
                        (value) {

                      currentRating =
                          value;

                      setModalState(
                        () {},
                      );
                    },
                  ),
                ],
              ),

              actions: [

                TextButton(

                  onPressed: () {

                    Navigator.pop(
                        context);
                  },

                  child:
                      const Text(
                    "Cancel",
                  ),
                ),

                ElevatedButton(

                  style:
                      ElevatedButton.styleFrom(

                    backgroundColor:
                        Colors.red,

                    foregroundColor:
                        Colors.white,
                  ),

                  onPressed:
                      () async {

                    SharedPreferences prefs =
                        await SharedPreferences
                            .getInstance();

                    String username =
                        prefs.getString(
                              'username',
                            ) ??
                            'Guest';

                    await ratingService
                        .addOrUpdateRating(

                      RatingModel(
                        filmId: filmId,
                        username:
                            username,
                        rating:
                            currentRating,
                      ),
                    );

                    await loadRating();

                    if (mounted) {

                      Navigator.pop(
                          context);
                    }

                    showSnack(
                      "Rating saved",
                      Colors.amber,
                    );
                  },

                  child:
                      const Text(
                    "Save",
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void showSnack(
    String text,
    Color color,
  ) {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(

        behavior:
            SnackBarBehavior
                .floating,

        backgroundColor:
            color,

        shape:
            RoundedRectangleBorder(

          borderRadius:
              BorderRadius.circular(
            14,
          ),
        ),

        content: Text(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xff121212),

      appBar: AppBar(

        backgroundColor:
            const Color(0xff121212),

        elevation: 0,

        automaticallyImplyLeading:
            false,

        title: const Text(

          "JURIX",

          style: TextStyle(

            color: Colors.red,

            fontSize: 28,

            fontWeight:
                FontWeight.bold,

            letterSpacing: 2,
          ),
        ),
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding:
              const EdgeInsets.all(
            16,
          ),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              Container(

                height: 240,

                width:
                    double.infinity,

                decoration:
                    BoxDecoration(

                  borderRadius:
                      BorderRadius
                          .circular(
                    24,
                  ),

                  image:
                      const DecorationImage(

                    image:
                        NetworkImage(
                      'https://images.thedirect.com/media/photos/endgameposter.jpg',
                    ),

                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(
                  height: 20),

              const Text(

                "Avengers Endgame",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontSize: 28,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 6),

              const Text(

                "Action • Adventure • Sci-Fi",

                style: TextStyle(

                  color:
                      Colors.white60,

                  fontSize: 15,
                ),
              ),

              const SizedBox(
                  height: 28),

              Container(

                width:
                    double.infinity,

                padding:
                    const EdgeInsets.all(
                  20,
                ),

                decoration:
                    BoxDecoration(

                  color:
                      const Color(
                    0xff1E1E1E,
                  ),

                  borderRadius:
                      BorderRadius
                          .circular(
                    24,
                  ),
                ),

                child: Column(

                  children: [

                    const Text(

                      "Movie Rating",

                      style: TextStyle(

                        color:
                            Colors.white,

                        fontSize: 20,

                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    RatingCircle(
                      rating:
                          averageRating,
                    ),

                    const SizedBox(
                        height: 20),

                    hasRated

                    ? Row(

                        children: [

                          Expanded(

                            child:
                                ElevatedButton.icon(

                              style:
                                  ElevatedButton.styleFrom(

                                backgroundColor:
                                    Colors.amber,

                                foregroundColor:
                                    Colors.black,

                                padding:
                                    const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),

                                shape:
                                    RoundedRectangleBorder(

                                  borderRadius:
                                      BorderRadius.circular(
                                    14,
                                  ),
                                ),
                              ),

                              onPressed:
                                  showRatingDialog,

                              icon:
                                  const Icon(
                                Icons.edit,
                              ),

                              label:
                                  Text(

                                "Edit (${myRating.toStringAsFixed(1)})",
                              ),
                            ),
                          ),

                          const SizedBox(
                              width: 10),

                          Expanded(

                            child:
                                ElevatedButton.icon(

                              style:
                                  ElevatedButton.styleFrom(

                                backgroundColor:
                                    Colors.red,

                                foregroundColor:
                                    Colors.white,

                                padding:
                                    const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),

                                shape:
                                    RoundedRectangleBorder(

                                  borderRadius:
                                      BorderRadius.circular(
                                    14,
                                  ),
                                ),
                              ),

                              onPressed:
                                  () async {

                                bool? confirm =
                                    await showDialog(

                                  context:
                                      context,

                                  builder:
                                      (_) {

                                    return AlertDialog(

                                      backgroundColor:
                                          const Color(
                                        0xff1E1E1E,
                                      ),

                                      title:
                                          const Text(

                                        "Delete Rating",

                                        style: TextStyle(
                                          color:
                                              Colors.white,
                                        ),
                                      ),

                                      content:
                                          const Text(

                                        "Delete your rating?",

                                        style: TextStyle(
                                          color:
                                              Colors.white70,
                                        ),
                                      ),

                                      actions: [

                                        TextButton(

                                          onPressed:
                                              () {

                                            Navigator.pop(
                                              context,
                                              false,
                                            );
                                          },

                                          child:
                                              const Text(
                                            "Cancel",
                                          ),
                                        ),

                                        ElevatedButton(

                                          style:
                                              ElevatedButton.styleFrom(
                                            backgroundColor:
                                                Colors.red,
                                          ),

                                          onPressed:
                                              () {

                                            Navigator.pop(
                                              context,
                                              true,
                                            );
                                          },

                                          child:
                                              const Text(
                                            "Delete",
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );

                                if (confirm ==
                                    true) {

                                  await deleteRating();
                                }
                              },

                              icon:
                                  const Icon(
                                Icons.delete,
                              ),

                              label:
                                  const Text(
                                "Delete",
                              ),
                            ),
                          ),
                        ],
                      )

                    : SizedBox(

                        width:
                            double.infinity,

                        child:
                            ElevatedButton.icon(

                          style:
                              ElevatedButton.styleFrom(

                            backgroundColor:
                                Colors.red,

                            foregroundColor:
                                Colors.white,

                            padding:
                                const EdgeInsets.symmetric(
                              vertical: 16,
                            ),

                            shape:
                                RoundedRectangleBorder(

                              borderRadius:
                                  BorderRadius.circular(
                                14,
                              ),
                            ),
                          ),

                          onPressed:
                              showRatingDialog,

                          icon:
                              const Icon(
                            Icons.star,
                          ),

                          label:
                              const Text(
                            "Give Rating",
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 30),

              const Text(

                "Comments",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontSize: 24,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 16),

              TextField(

                controller:
                    commentController,

                style:
                    const TextStyle(
                  color:
                      Colors.white,
                ),

                decoration:
                    InputDecoration(

                  hintText:
                      "Write comment...",

                  hintStyle:
                      const TextStyle(
                    color:
                        Colors.white54,
                  ),

                  filled: true,

                  fillColor:
                      const Color(
                    0xff1E1E1E,
                  ),

                  suffixIcon:
                      IconButton(

                    icon: const Icon(
                      Icons.send,
                      color:
                          Colors.red,
                    ),

                    onPressed:
                        addComment,
                  ),

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius
                            .circular(
                      18,
                    ),

                    borderSide:
                        BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(
                  height: 20),

              ListView.builder(

                itemCount:
                    comments.length,

                shrinkWrap: true,

                physics:
                    const NeverScrollableScrollPhysics(),

                itemBuilder:
                    (context, index) {

                  final comment =
                      comments[index];

                  return Padding(

                    padding:
                        const EdgeInsets
                            .only(
                      bottom: 14,
                    ),

                    child:
                        CommentCard(

                      comment:
                          comment,

                      onEdit: () {
                        editComment(
                          comment,
                        );
                      },

                      onDelete:
                          () async {

                        await commentService
                            .deleteComment(
                          comment.id!,
                        );

                        await loadComments();

                        showSnack(
                          "Comment deleted",
                          Colors.red,
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}