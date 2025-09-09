import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:netflix_clone/hot_news.dart';
import 'package:netflix_clone/netflix_home.dart';
import 'package:netflix_clone/search_screen.dart';

class navbar extends StatefulWidget {
  const navbar({super.key});
  @override
  State<navbar> createState() => _navbarState();
}

class _navbarState extends State<navbar> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Scaffold(
          bottomNavigationBar: Container(
            color: Colors.black,
            height: 70,
            child: const TabBar(
              tabs: [
                Tab(
                  icon: Icon(Iconsax.home5),
                  text: "Home",
                ),
                Tab(
                  icon: Icon(Iconsax.search_normal),
                  text: "Search",
                ),
                Tab(
                  icon: Icon(Icons.photo_library_outlined),
                  text: "Hot News",
                )
              ],
              indicatorColor: Colors.transparent,
              unselectedLabelColor: Colors.grey,
              labelColor: Colors.white,
            ),
          ),
          body: const TabBarView(
              children: [NetflixHome(), searchScreen(), hotnewsscreen()]),
        ));
  }
}
