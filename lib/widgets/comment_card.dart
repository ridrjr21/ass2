import 'package:flutter/material.dart';

import '../models/comment_model.dart';

class CommentCard extends StatelessWidget {

  final CommentModel comment;

  final VoidCallback onEdit;

  final VoidCallback onDelete;

  const CommentCard({

    super.key,

    required this.comment,

    required this.onEdit,

    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
          const EdgeInsets.all(
        16,
      ),

      decoration:
          BoxDecoration(

        color:
            const Color(
          0xff1E1E1E,
        ),

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        border: Border.all(
          color:
              Colors.white10,
        ),

        boxShadow: const [

          BoxShadow(

            color:
                Colors.black26,

            blurRadius: 8,

            offset:
                Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(

            children: [

              Container(

                width: 42,
                height: 42,

                decoration:
                    const BoxDecoration(

                  color:
                      Colors.red,

                  shape:
                      BoxShape.circle,
                ),

                child: Center(

                  child: Text(

                    comment.username[0]
                        .toUpperCase(),

                    style:
                        const TextStyle(

                      color:
                          Colors.white,

                      fontWeight:
                          FontWeight.bold,

                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                  width: 12),

              Expanded(

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(

                      comment.username,

                      style:
                          const TextStyle(

                        color:
                            Colors.white,

                        fontWeight:
                            FontWeight.bold,

                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(
                        height: 2),

                    Text(

                      comment.createdAt
                          .split(' ')
                          .first,

                      style:
                          const TextStyle(

                        color:
                            Colors.white54,

                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              PopupMenuButton(

                color:
                    const Color(
                  0xff2A2A2A,
                ),

                icon: const Icon(
                  Icons.more_vert,
                  color:
                      Colors.white70,
                ),

                itemBuilder:
                    (context) => [

                  PopupMenuItem(

                    onTap: onEdit,

                    child: const Row(

                      children: [

                        Icon(
                          Icons.edit,
                          color:
                              Colors.white,
                        ),

                        SizedBox(
                            width: 10),

                        Text(
                          "Edit",
                          style: TextStyle(
                            color:
                                Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  PopupMenuItem(

                    onTap: onDelete,

                    child: const Row(

                      children: [

                        Icon(
                          Icons.delete,
                          color:
                              Colors.red,
                        ),

                        SizedBox(
                            width: 10),

                        Text(
                          "Delete",
                          style: TextStyle(
                            color:
                                Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(
              height: 14),

          Text(

            comment.comment,

            style:
                const TextStyle(

              color:
                  Colors.white70,

              fontSize: 15,

              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}