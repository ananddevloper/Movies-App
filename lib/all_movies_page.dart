import 'dart:convert';
import 'dart:math';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:http/http.dart';
import 'package:moves_app/moves_home_page.dart';
import 'package:moves_app/movies_details_page.dart';

class AllMoviesPage extends StatefulWidget {
  const AllMoviesPage({super.key});

  @override
  State<AllMoviesPage> createState() => _AllMoviesPageState();
}

class _AllMoviesPageState extends State<AllMoviesPage> {
  List<Map<String, dynamic>> nowPlayingMovies = []; // Ye list variable hai
  List<Map<String, dynamic>> popularMoviesSections = [];
  List<Map<String, dynamic>> topRatedMoviesSections = [];
  List<Map<String,dynamic>> upcomingMoviesSections = [];
  
  void allCategoryMovies() async {
    var headers = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIzZjcxYzU2MDRhNWRlNjZlYjYyZjM1MjYzYjZhMjY4MiIsIm5iZiI6MTc2Mzc5NjAxNy44MjIsInN1YiI6IjY5MjE2NDMxN2YxZWM0OWE1NmEzYWMyYiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.o9BJ2GNl3lIL-1DOeLVrpBC3UVrBGf_2iO2yw7ksi_k',
      'accept': 'application/json',
    };

    Uri uri = Uri.parse(
      'https://api.themoviedb.org/3/movie/now_playing?language=en-US&page=1',
    );  //API end point

    Response response = await get(uri, headers: headers); // Get request bheja

    Map data = jsonDecode(response.body);  // JSON response ko dart Map me convert kiya

    List resultList = data['results'];    // result key se movies ki list neklai

    nowPlayingMovies = resultList
    
        .map((e) => e as Map<String, dynamic>)
        .toList();
       // raw list ko proper List<Map> me convert kiya
    setState(() {});
  }

  void popularMovies() async {
    ///////////// Second API call here.
    var headers = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIzZjcxYzU2MDRhNWRlNjZlYjYyZjM1MjYzYjZhMjY4MiIsIm5iZiI6MTc2Mzc5NjAxNy44MjIsInN1YiI6IjY5MjE2NDMxN2YxZWM0OWE1NmEzYWMyYiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.o9BJ2GNl3lIL-1DOeLVrpBC3UVrBGf_2iO2yw7ksi_k',
      'accept': 'application/json',
    };

    Uri uri = Uri.parse(
      'https://api.themoviedb.org/3/movie/popular?language=en-US&page=1',
    );

    Response response = await get(uri, headers: headers);
    print(response);
    Map data = jsonDecode(response.body);

    List resultList = data['results'];

    popularMoviesSections = resultList
        .map((e) => e as Map<String, dynamic>)
        .toList();
    print(popularMoviesSections);
    setState(() {});
  }

  ////// Third api call

  void topRatedMovies() async {
    var headers = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIzZjcxYzU2MDRhNWRlNjZlYjYyZjM1MjYzYjZhMjY4MiIsIm5iZiI6MTc2Mzc5NjAxNy44MjIsInN1YiI6IjY5MjE2NDMxN2YxZWM0OWE1NmEzYWMyYiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.o9BJ2GNl3lIL-1DOeLVrpBC3UVrBGf_2iO2yw7ksi_k',
      'accept': 'application/json',
    };

    Uri uri = Uri.parse(
      'https://api.themoviedb.org/3/movie/top_rated?language=en-US&page=1',
    );

    Response response = await get(uri, headers: headers);

    Map data = jsonDecode(response.body);
    List resultList = data['results'];

    topRatedMoviesSections = resultList
        .map((e) => e as Map<String, dynamic>)
        .toList();

    setState(() {});
  }

  void upcomingMovies () async {
var headers = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIzZjcxYzU2MDRhNWRlNjZlYjYyZjM1MjYzYjZhMjY4MiIsIm5iZiI6MTc2Mzc5NjAxNy44MjIsInN1YiI6IjY5MjE2NDMxN2YxZWM0OWE1NmEzYWMyYiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.o9BJ2GNl3lIL-1DOeLVrpBC3UVrBGf_2iO2yw7ksi_k',
      'accept': 'application/json',
    };

Uri uri = Uri .parse('https://api.themoviedb.org/3/movie/upcoming?language=en-US&page=1');
 Response response = await get(uri,headers: headers);
Map data = jsonDecode(response.body);
List resultList = data['results'];

upcomingMoviesSections = resultList.map((e)=> e as Map<String,dynamic>).toList();

setState(() {
  
});

}

  @override
  void initState() {
    // TODO: implement initState
    allCategoryMovies();
    popularMovies();
    topRatedMovies();
    upcomingMovies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello Anand',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Lets explore your favorite movies',
                style: TextStyle(fontSize: 14, color: Colors.white),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: CircleAvatar(
              backgroundColor: Colors.blue,
              child: Icon(Icons.person),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Now Playing',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder:(context) => AllMovies() ) );
                    },
                    child: Text(
                      'see More',
                      style: TextStyle(fontSize: 17, color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              CarouselSlider(
                items: nowPlayingMovies.map((e) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder:(context) => MoviesDetails(movieId: e['id'].toString(),)),);
                    },
                    child: getCarousalContainer(
                      image: 'https://image.tmdb.org/t/p/w500${e['poster_path']}',
                      ntitle: e['original_title'],
                      nSubTitle: e['title'],
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  height: 190,
                  autoPlay: true,
                  viewportFraction: 0.8,
                  enlargeCenterPage: true,
                  scrollDirection: Axis.horizontal, // THIS makes it horizontal
                ),
              ),
              SizedBox(height: 20),
              getHintMetarial(title: 'Popular', subTitle: 'See More'),
              SizedBox(height: 20),
              getTvShows(movieList: popularMoviesSections),
              SizedBox(height: 20),
              getHintMetarial(title: 'Top Rated', subTitle: 'See More'),
              SizedBox(height: 20),
              getTvShows(movieList: topRatedMoviesSections),
              SizedBox(height: 20),
              getHintMetarial(title: 'Upcoming ', subTitle: 'See More'),
              SizedBox(height: 20),
              getTvShows(movieList: upcomingMoviesSections),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Row getHintMetarial({required String title, required String subTitle}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 26,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AllMovies()),
            );
          },
          child: Text(
            subTitle,
            style: TextStyle(
              fontSize: 17,
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }

  SizedBox getTvShows({required List<Map<String, dynamic>> movieList}) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: movieList.length,
        separatorBuilder: (context, index) => SizedBox(width: 15),
        itemBuilder: (context, index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SizedBox(
                  width: 160,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder:(context) => MoviesDetails(movieId: movieList[index]['id'].toString(),)));
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(20),
                      child: Image.network(
                        "https://image.tmdb.org/t/p/w500${movieList[index]['poster_path']}",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movieList[index]['original_title'],
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    movieList[index]['release_date'],
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget getCarousalContainer({
    required String image,
    required String ntitle,
    required String nSubTitle,
  }) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(12),
          child: Image.network(
            image,
            fit: BoxFit.cover,
            width: double.maxFinite,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),            
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.2), // Light black
                  Colors.black.withOpacity(0.4), // Dark black
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ntitle,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  nSubTitle,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
