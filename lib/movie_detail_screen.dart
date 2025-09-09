import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:netflix_clone/Model/movie_details.dart';
import 'package:netflix_clone/Model/recomendation_movies.dart';
import 'package:netflix_clone/nav_bar.dart';
import 'package:netflix_clone/services/apiservices.dart';
import 'package:netflix_clone/utility/utilis.dart';

class detailscreen extends StatefulWidget {
  final int movieId;
  const detailscreen({super.key, required this.movieId});

  @override
  State<detailscreen> createState() => _detailscreenState();
}

class _detailscreenState extends State<detailscreen> {
  late Future<movieDetalis?> moviedetalis;
  late Future<recomendationMovies?> movierecomendation;
  Apiservies api = Apiservies();
  @override
  void initState() {
    fetchdata();
    super.initState();
  }

  fetchdata() {
    moviedetalis = api.details(widget.movieId);
    movierecomendation = api.recomendation(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    String formateruntime(int runtime) {
      int hour = runtime ~/ 60;
      int sec = runtime % 60;

      return "${hour}h ${sec}sec";
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: FutureBuilder(
            future: moviedetalis,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                final movie = snapshot.data;
                String? generstext =
                    movie?.genres?.map((genres) => genres.name).join(", ");
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: size.height * 0.4,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: CachedNetworkImageProvider(
                                      "$imageurl${movie?.posterPath}"))),
                        ),
                        Positioned(
                            top: 50,
                            right: 10,
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: Colors.black45,
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) => navbar()));
                                    },
                                    child: const Icon(
                                      Icons.close,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                const CircleAvatar(
                                  backgroundColor: Colors.black45,
                                  child: Icon(
                                    Icons.cast,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            )),
                        const Positioned(
                            top: 100,
                            bottom: 100,
                            right: 100,
                            left: 100,
                            child: Icon(
                              Icons.play_circle_outline,
                              color: Colors.white,
                              size: 80,
                            ))
                      ],
                    ),
                    Padding(
                        padding:
                            const EdgeInsets.only(top: 10, left: 10, right: 10),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  "${movie?.title}",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontSize: 22),
                                ),
                                const Spacer(),
                                Image.asset(
                                  "assets/netflixlogo.png",
                                  height: 30,
                                ),
                                const Text(
                                  "S E R I E S",
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 16),
                                )
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  DateTime.tryParse(movie!.releaseDate ?? "")
                                          ?.year
                                          .toString() ??
                                      "",
                                  style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  formateruntime(movie.runtime ?? 0),
                                  style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Text(
                                  "HD",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white54,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        )),
                    const SizedBox(
                      height: 10,
                    ),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        onPressed: () {},
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.play_arrow,
                                    size: 30, color: Colors.black),
                                Text(
                                  "Play",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                )
                              ]),
                        )),
                    const SizedBox(
                      height: 10,
                    ),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade700,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        onPressed: () {},
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.download,
                                    size: 30, color: Colors.white),
                                Text(
                                  "Download",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                )
                              ]),
                        )),
                    const SizedBox(
                      height: 15,
                    ),
                    Text(
                      generstext!,
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      movie.overview.toString(),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14, color: Colors.white),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Icon(
                              Icons.add,
                              size: 35,
                              color: Colors.white,
                            ),
                            Text(
                              "My List",
                              style: TextStyle(color: Colors.white),
                            )
                          ],
                        ),
                        Column(
                          children: [
                            Icon(
                              Icons.thumb_up_alt_outlined,
                              size: 30,
                              color: Colors.white,
                            ),
                            Text(
                              "Rate",
                              style: TextStyle(color: Colors.white),
                            )
                          ],
                        ),
                        Column(
                          children: [
                            Icon(
                              Icons.share,
                              size: 30,
                              color: Colors.white,
                            ),
                            Text(
                              "Share",
                              style: TextStyle(color: Colors.white),
                            )
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    FutureBuilder(
                        future: movierecomendation,
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            final rmovie = snapshot.data;
                            return rmovie!.results!.isEmpty
                                ? const SizedBox()
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "More Like this",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      SizedBox(
                                        height: 200,
                                        child: ListView.builder(
                                            itemCount: rmovie.results?.length,
                                            scrollDirection: Axis.horizontal,
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 10),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                detailscreen(
                                                                    movieId: rmovie
                                                                            .results![index]
                                                                            .id ??
                                                                        0)));
                                                  },
                                                  child: CachedNetworkImage(
                                                    imageUrl:
                                                        "$imageurl${rmovie.results?[index].posterPath}",
                                                    height: 200,
                                                    width: 150,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              );
                                            }),
                                      )
                                    ],
                                  );
                          }
                          return const Text("Something went wrong");
                        })
                  ],
                );
              } else {
                return CircularProgressIndicator(
                  color: Colors.red,
                );
              }
            }),
      ),
    );
  }
}
