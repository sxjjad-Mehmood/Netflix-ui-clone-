import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:netflix_clone/Login.dart';
import 'package:netflix_clone/Model/Movie_Model.dart';
import 'package:netflix_clone/Model/popular_Tvseries.dart';
import 'package:netflix_clone/Model/top_rated.dart';
import 'package:netflix_clone/Model/trending_Movies.dart';
import 'package:netflix_clone/Model/upcoming_movies.dart';
import 'package:netflix_clone/movie_detail_screen.dart';
import 'package:netflix_clone/search_screen.dart';
import 'package:netflix_clone/services/apiservices.dart';
import 'package:netflix_clone/services/authentication.dart';
import 'package:netflix_clone/utility/utilis.dart';

class NetflixHome extends StatefulWidget {
  const NetflixHome({super.key});

  @override
  State<NetflixHome> createState() => _NetflixHomeState();
}

class _NetflixHomeState extends State<NetflixHome> {
  ScrollController _scrollController = ScrollController();
  final Apiservies api = Apiservies();
  late Future<Movie?> moviedata;
  late Future<upcomingMovies?> upcomingmovies;
  late Future<trendingMovies?> trendingmovies;
  late Future<topRated?> topratedmovies;
  late Future<popularSeries?> series;

  @override
  void initState() {
    moviedata = api.fetchmovies();
    upcomingmovies = api.upcoming();
    trendingmovies = api.trending();
    topratedmovies = api.toprated();
    series = api.popular();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Image.asset(
                    "assets/netflix.jpg",
                    height: 50,
                  ),
                  const Spacer(),
                  IconButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const searchScreen()));
                      },
                      icon: const Icon(
                        Icons.search,
                        size: 25,
                        color: Colors.white,
                      )),
                  const Icon(Icons.download, size: 25, color: Colors.white),
                  const SizedBox(
                    width: 10,
                  ),
                  const Icon(
                    Icons.cast,
                    size: 25,
                    color: Colors.white,
                  ),
                  IconButton(
                    splashColor: Colors.white,
                    onPressed: () async {
                      await serviceauth().signout();
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => loginscreen()));
                    },
                    icon: Column(
                      children: [
                        Icon(
                          Icons.person_rounded,
                        ),
                        Text(
                          "Logout",
                          style: TextStyle(color: Colors.white70),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  MaterialButton(
                    onPressed: () {
                      _scrollController.animateTo(700,
                          duration: Duration(milliseconds: 3),
                          curve: Curves.easeInCirc);
                    },
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: Colors.white)),
                    child: const Text(
                      "TV Shows",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  MaterialButton(
                    onPressed: () {
                      _scrollController.animateTo(300,
                          duration: Duration(milliseconds: 3),
                          curve: Curves.bounceIn);
                    },
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: Colors.white)),
                    child: const Text(
                      "Movies",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  MaterialButton(
                    onPressed: () {},
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: Colors.white)),
                    child: const Row(
                      children: [
                        Text(
                          "Categeries",
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white,
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 500,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white70),
                    ),
                    child: FutureBuilder(
                        future: moviedata,
                        builder: (context, snapshort) {
                          if (snapshort.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(
                                color: Colors.red,
                              ),
                            );
                          } else if (snapshort.hasError) {
                            return Center(
                              child: Text(
                                "Error ${snapshort.error}",
                              ),
                            );
                          } else if (snapshort.hasData) {
                            final movie = snapshort.data!.results;
                            return ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: PageView.builder(
                                    itemCount: movie?.length,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) {
                                      final movies = movie?[index];
                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      detailscreen(
                                                        movieId:
                                                            movies!.id ?? 0,
                                                      )));
                                        },
                                        child: Container(
                                          width: 370,
                                          height: 480,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Colors.white,
                                              image: DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image: CachedNetworkImageProvider(
                                                      "$imageurl${movies?.posterPath}"))),
                                        ),
                                      );
                                    }));
                          } else {
                            return const Center(
                              child: Text("Error in fetching"),
                            );
                          }
                        }),
                  ),
                  Positioned(
                      bottom: 20,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Container(
                              height: 50,
                              width: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.white,
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.play_arrow,
                                    color: Colors.black,
                                    size: 30,
                                  ),
                                  Text(
                                    "Play",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18),
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(width: 15),
                            Container(
                              height: 50,
                              width: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.grey.shade700,
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                  Text(
                                    "My List",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ))
                ],
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            movietype(
                future: trendingmovies,
                movietype: "Trending Movies",
                isReverse: true),
            movietype(
              future: upcomingmovies,
              movietype: "Upcoming Movies",
            ),
            movietype(
              future: series,
              movietype: "Popular TV Series -Must Watch For You",
            ),
            movietype(
              future: topratedmovies,
              movietype: "TOP Rated Movies",
            ),
          ],
        ),
      ),
    );
  }

  Padding movietype(
      {required Future future,
      required String movietype,
      bool isReverse = false}) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            movietype,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          SizedBox(
              height: 180,
              width: double.maxFinite,
              child: FutureBuilder(
                  future: future,
                  builder: (context, snapshort) {
                    if (snapshort.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Colors.red,
                        ),
                      );
                    } else if (snapshort.hasError) {
                      return Center(
                        child: Text(
                          "Error ${snapshort.error}",
                        ),
                      );
                    } else if (snapshort.hasData) {
                      final movied = snapshort.data!.results;
                      return ListView.builder(
                          reverse: isReverse,
                          itemCount: movied?.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final movie = movied?[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => detailscreen(
                                              movieId: movie?.id ?? 0)));
                                },
                                child: Container(
                                  width: 130,
                                  decoration: BoxDecoration(
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: CachedNetworkImageProvider(
                                              "$imageurl${movie?.posterPath}"))),
                                ),
                              ),
                            );
                          });
                    } else {
                      return const Center(
                        child: Text("Error in fetching"),
                      );
                    }
                  }))
        ],
      ),
    );
  }
}
