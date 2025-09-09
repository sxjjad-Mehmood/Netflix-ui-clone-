import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:netflix_clone/Model/tmdb_trending.dart';
import 'package:netflix_clone/services/apiservices.dart';
import 'package:netflix_clone/utility/utilis.dart';

import 'movie_detail_screen.dart';

class hotnewsscreen extends StatefulWidget {
  const hotnewsscreen({super.key});

  @override
  State<hotnewsscreen> createState() => _hotnewsscreenState();
}

class _hotnewsscreenState extends State<hotnewsscreen> {
  final Apiservies api = Apiservies();
  late Future<TmdbTrending?> mdtrendingapi;

  @override
  void initState() {
    mdtrendingapi = api.tmdbtrending();

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // to get the short name
    String shortname(String name) {
      return name.length > 3 ? name.substring(0, 3) : name;
    }

    // convert month in number into string
    String dateformat(String dateapi) {
      DateTime parseddate = DateTime.parse(dateapi);
      return DateFormat("MMMM").format(parseddate);
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          "Hot News",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: FutureBuilder(
          future: mdtrendingapi,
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
              final movie = snapshort.data?.results;
              return ListView.builder(
                  // shrinkWrap: true,
                  itemCount: movie?.length,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    final movies = movie?[index];
                    String firstDate = movies?.firstAirDate?.isNotEmpty == true
                        ? DateTime.tryParse(movies!.firstAirDate!)
                                ?.day
                                .toString() ??
                            ""
                        : "";
                    String releaseDay = movies?.releaseDate?.isNotEmpty == true
                        ? DateTime.tryParse(movies!.releaseDate!)
                                ?.day
                                .toString() ??
                            ""
                        : "";

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => detailscreen(
                                          movieId: movies?.id ?? 0,
                                        )));
                          },
                          child: Row(
                            children: [
                              Expanded(
                                  flex: 3,
                                  child: Column(
                                    children: [
                                      // this because we used api we used some place releasedate,firstdate
                                      Text(
                                        movies?.releaseDate == null
                                            ? firstDate
                                            : releaseDay,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                      ),
                                      Text(
                                        //The line of code is checking whether the releaseDate of the movies object is null. If releaseDate is null, it falls back to using the firstAirDate (another property of movies). It converts both dates to a string and formats them using the dateformat function, and then shortens the result using the shortname function.
                                        movies?.releaseDate == null
                                            ? shortname(dateformat(movies
                                                    ?.firstAirDate!
                                                    .toString() ??
                                                ""))
                                            : shortname(dateformat(movies
                                                    ?.releaseDate!
                                                    .toString() ??
                                                "")),
                                        style: const TextStyle(
                                            fontSize: 20,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),
                                      )
                                    ],
                                  )),
                              Expanded(
                                  flex: 8,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 300,
                                        decoration: BoxDecoration(
                                            image: DecorationImage(
                                                fit: BoxFit.cover,
                                                image: CachedNetworkImageProvider(
                                                    "$imageurl${movies?.backdropPath}"))),
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        children: [
                                          const Text("Coming on",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              )),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text(
                                            movies?.releaseDate == null
                                                ? firstDate
                                                : releaseDay,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text(
                                            movies?.releaseDate == null
                                                ? shortname(dateformat(movies
                                                        ?.firstAirDate!
                                                        .toString() ??
                                                    ""))
                                                : shortname(dateformat(movies
                                                        ?.releaseDate!
                                                        .toString() ??
                                                    "")),
                                            style: const TextStyle(
                                                fontSize: 18,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          const Spacer(),
                                          const Icon(
                                            Icons.notification_add,
                                            color: Colors.white,
                                            size: 30,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          const Icon(
                                            Icons.info_outline,
                                            color: Colors.white,
                                            size: 30,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Text(
                                        movies!.overview.toString(),
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            color: Colors.white),
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      )
                                    ],
                                  )),
                            ],
                          )),
                    );
                  });
            } else {
              return const Center(
                child: Text(
                  "Error in fetching",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
          }),
    );
  }
}
