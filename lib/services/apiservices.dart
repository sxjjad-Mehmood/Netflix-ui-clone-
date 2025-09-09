import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:netflix_clone/Model/Movie_Model.dart';
import 'package:netflix_clone/Model/movie_details.dart';
import 'package:netflix_clone/Model/popular_Tvseries.dart';
import 'package:netflix_clone/Model/recomendation_movies.dart';
import 'package:netflix_clone/Model/search_movies.dart';
import 'package:netflix_clone/Model/tmdb_trending.dart';
import 'package:netflix_clone/Model/top_rated.dart';
import 'package:netflix_clone/Model/trending_Movies.dart';
import 'package:netflix_clone/Model/upcoming_movies.dart';
import 'package:netflix_clone/utility/utilis.dart';

var key = "?api_key=$apikey";

class Apiservies {
  // now playing
  Future<Movie?> fetchmovies() async {
    try {
      const endpoint = "movie/now_playing";
      final apiurl = "$baseurl$endpoint$key";
      var response = await http.get(Uri.parse(apiurl));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        return Movie.fromJson(data);
      } else {
        throw Exception("Problem in api fateching");
      }
    } catch (e) {
      print("ther is error in fateching in api $e");
      return null;
    }
  }

  // upcoming
  Future<upcomingMovies?> upcoming() async {
    try {
      var endpoint = "movie/upcoming";
      var apiurl = "$baseurl$endpoint$key";
      var response = await http.get(Uri.parse(apiurl));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        return upcomingMovies.fromJson(data);
      } else {
        throw Exception("error during fatching api");
      }
    } catch (e) {
      print("error $e");
      return null;
    }
  }

//   trending Movies
  Future<trendingMovies?> trending() async {
    try {
      var endpoint = "trending/movie/day";
      var apiurl = "$baseurl$endpoint$key";
      var response = await http.get(Uri.parse(apiurl));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        return trendingMovies.fromJson(data);
      } else {
        throw Exception("error during fatching api");
      }
    } catch (e) {
      print("error $e");
      return null;
    }
  }

//   top rated
  Future<topRated?> toprated() async {
    try {
      var endpoint = "movie/top_rated";
      var apiurl = "$baseurl$endpoint$key";
      var response = await http.get(Uri.parse(apiurl));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        return topRated.fromJson(data);
      } else {
        throw Exception("error during fatching api");
      }
    } catch (e) {
      print("error $e");
      return null;
    }
  }

//   popular movies
  Future<popularSeries?> popular() async {
    try {
      const endpoint = "tv/popular";
      var apiurl = "$baseurl$endpoint$key";
      var response = await http.get(Uri.parse(apiurl));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return popularSeries.fromJson(data);
      } else {
        throw Exception("Error while fateching Api");
      }
    } catch (e) {
      print("Error$e");
      return null;
    }
  }

//   details movies
  Future<movieDetalis?> details(int movieId) async {
    try {
      final endpoint = "movie/$movieId";
      var apiurl = "$baseurl$endpoint$key";
      var response = await http.get(Uri.parse(apiurl));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return movieDetalis.fromJson(data);
      } else {
        throw Exception("Error while fateching Api");
      }
    } catch (e) {
      print("Error$e");
      return null;
    }
  }

//   recomendation movies
  Future<recomendationMovies?> recomendation(int movieId) async {
    try {
      final endpoint = "movie/$movieId/recommendations";
      var apiurl = "$baseurl$endpoint$key";
      var response = await http.get(Uri.parse(apiurl));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return recomendationMovies.fromJson(data);
      } else {
        throw Exception("Error while fateching Api");
      }
    } catch (e) {
      print("Error$e");
      return null;
    }
  }

  // search movies
  Future<searchMovies?> search(String query) async {
    try {
      final endpoint = "search/movie?query=$query";
      // soe time apikey not work in search for that we used header token
      var apiurl = "$baseurl$endpoint";
      var response = await http.get(Uri.parse(apiurl), headers: {
        "Authorization":
            "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIyMTE4NTJmYTgxYTlkNzZlYzQ0NTA4Njk5ZjkwNDYzYyIsIm5iZiI6MTc0NTcyNjEyNS43NzksInN1YiI6IjY4MGRhYWFkNzFkZWRjYjhhY2VhZDQzZSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.-4CMZije_a53UiYM3c9-Vo8dGuGwqvDZGsPOrUaa6QA"
      });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return searchMovies.fromJson(data);
      } else {
        throw Exception("Error while fateching Api");
      }
    } catch (e) {
      print("Error$e");
      return null;
    }
  }

  // tmdb trending
  Future<TmdbTrending?> tmdbtrending() async {
    try {
      final endpoint = "trending/all/day";
      var apiurl = "$baseurl$endpoint$key";
      var response = await http.get(Uri.parse(apiurl));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return TmdbTrending.fromJson(data);
      } else {
        throw Exception("Error while fateching Api");
      }
    } catch (e) {
      print("Error$e");
      return null;
    }
  }
}
