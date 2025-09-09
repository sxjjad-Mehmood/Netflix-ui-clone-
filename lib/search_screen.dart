import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:netflix_clone/Model/search_movies.dart';
import 'package:netflix_clone/Model/trending_Movies.dart';
import 'package:netflix_clone/movie_detail_screen.dart';
import 'package:netflix_clone/services/apiservices.dart';
import 'package:netflix_clone/utility/utilis.dart';

class searchScreen extends StatefulWidget {
  const searchScreen({super.key});

  @override
  State<searchScreen> createState() => _searchScreenState();
}

class _searchScreenState extends State<searchScreen> {
  Apiservies api = Apiservies();
  TextEditingController searchcontroller = TextEditingController();
  late searchMovies searchmovie;
  late Future<trendingMovies?> trendingmovies;
  void search(String query) {
    api.search(query).then((result) {
      setState(() {
        searchmovie = result!;
      });
    });
  }

  @override
  void initState() {
    trendingmovies = api.trending();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: searchcontroller,
                decoration: InputDecoration(
                    prefix: const Icon(
                      CupertinoIcons.search,
                      color: Colors.grey,
                    ),
                    suffix: const Icon(
                      Icons.cancel,
                      color: Colors.grey,
                    ),
                    hintText: "Search",
                    focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.redAccent),
                        borderRadius: BorderRadius.circular(20)),
                    filled: true,
                    fillColor: Colors.grey.withOpacity(0.3)),
                style: const TextStyle(color: Colors.white),
                onChanged: (value) {
                  if (value.isEmpty) {
                  } else {
                    search(searchcontroller.text);
                  }
                },
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            searchcontroller.text.isEmpty
                ? FutureBuilder(
                    future: trendingmovies,
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        final rmovie = snapshot.data!.results;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 10,
                            ),
                            const Text(
                              "Top Search",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            ListView.builder(
                                itemCount: rmovie?.length,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  final topmovies = rmovie?[index];
                                  return Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(5),
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        detailscreen(
                                                            movieId:
                                                                topmovies.id ??
                                                                    0)));
                                          },
                                          child: Container(
                                            height: 100,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(20)),
                                            child: Row(
                                              children: [
                                                CachedNetworkImage(
                                                  imageUrl:
                                                      '$imageurl${topmovies?.backdropPath}',
                                                  fit: BoxFit.contain,
                                                  width: 150,
                                                ),
                                                const SizedBox(
                                                  width: 20,
                                                ),
                                                Flexible(
                                                    child: Text(
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  topmovies!.title.toString(),
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white,
                                                      fontSize: 16),
                                                ))
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      const Positioned(
                                          top: 40,
                                          right: 20,
                                          child: Icon(
                                            Icons.play_circle_outline,
                                            color: Colors.white,
                                            size: 25,
                                          ))
                                    ],
                                  );
                                })
                          ],
                        );
                      }

                      return const CircularProgressIndicator(
                        color: Colors.red,
                      );
                    },
                  )
                : searchmovie == null
                    ? const SizedBox.shrink()
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: searchmovie.results?.length,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final searchm = searchmovie.results?[index];
                          return searchm?.backdropPath == null
                              ? const SizedBox()
                              : Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      detailscreen(
                                                          movieId: searchm.id ??
                                                              0)));
                                        },
                                        child: Container(
                                          height: 100,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20)),
                                          child: Row(
                                            children: [
                                              CachedNetworkImage(
                                                imageUrl:
                                                    '$imageurl${searchm?.backdropPath}',
                                                fit: BoxFit.contain,
                                                width: 150,
                                              ),
                                              const SizedBox(
                                                width: 20,
                                              ),
                                              Flexible(
                                                  child: Text(
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                searchm!.title.toString(),
                                                style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                    fontSize: 16),
                                              ))
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                        top: 40,
                                        right: 20,
                                        child: Icon(
                                          Icons.play_circle_outline,
                                          color: Colors.white,
                                          size: 25,
                                        ))
                                  ],
                                );
                        })
          ],
        ),
      ),
    );
  }
}
