import 'package:flutter/material.dart';

class RatingCircle extends StatelessWidget {

  final double rating;

  const RatingCircle({
    super.key,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      width: 130,
      height: 130,

      child: Stack(

        alignment: Alignment.center,

        children: [

          SizedBox(

            width: 130,
            height: 130,

            child:
                CircularProgressIndicator(

              value: rating / 5,

              strokeWidth: 10,

              backgroundColor:
                  Colors.white12,

              valueColor:
                  const AlwaysStoppedAnimation(
                Colors.amber,
              ),
            ),
          ),

          Container(

            width: 95,
            height: 95,

            decoration:
                const BoxDecoration(

              color:
                  Color(0xff121212),

              shape: BoxShape.circle,
            ),

            child: Center(

              child: Column(

                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  Text(

                    rating
                        .toStringAsFixed(
                      1,
                    ),

                    style:
                        const TextStyle(

                      color:
                          Colors.white,

                      fontSize: 30,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 2),

                  const Text(

                    "Rating",

                    style: TextStyle(

                      color:
                          Colors.white54,

                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}