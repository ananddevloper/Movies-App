import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class MoviesDetails extends StatefulWidget {
  //Widget ka structure
  const MoviesDetails({super.key, required this.movieId});
  final String movieId; // yaha se dusare page se id aati hai.
  @override
  State<MoviesDetails> createState() => _MoviesDetailsState();
} //Widget ka structure

class _MoviesDetailsState extends State<MoviesDetails> {
  Map<String, dynamic> movieDetails = {}; // Api se aane wale full dat
  bool loading = false; // loader dikhane kly
  void fatchMoviesDetails() async {
    //Api call karne wala method

    var headers = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIzZjcxYzU2MDRhNWRlNjZlYjYyZjM1MjYzYjZhMjY4MiIsIm5iZiI6MTc2Mzc5NjAxNy44MjIsInN1YiI6IjY5MjE2NDMxN2YxZWM0OWE1NmEzYWMyYiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.o9BJ2GNl3lIL-1DOeLVrpBC3UVrBGf_2iO2yw7ksi_k',
      'accept': 'application/json',
    };

    Uri uri = Uri.parse(
      'https://api.themoviedb.org/3/movie/${widget.movieId}?language=en-US',
    );
    print(uri);

    setState(() {
      loading = true;
    });

    Response response = await get(uri, headers: headers);
    loading = false; //value change ki, par ye setstate ke bahar hai
    Map<String, dynamic> data = jsonDecode(response.body);
    movieDetails = data;
    setState(() {
      //yaha pe UI ko refresh karwa diya (loading & moviesDetails dono update)
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    fatchMoviesDetails();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      // appBar: AppBar(),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 500,
                    child: Stack(
                      children: [
                        Image.network(
                          'https://image.tmdb.org/t/p/w500${movieDetails['poster_path']}',
                          width: double.infinity,
                          height: double.maxFinite,
                          fit: BoxFit.cover,
                        ),
                        Positioned(
                          bottom: 20,
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                              ),
                              child: Row(
                                spacing: 10,
                                children: [
                                  Icon(
                                    Icons.play_circle_fill,
                                    color: Colors.white,
                                  ),
                                  Text(
                                    'Play',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 20,
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: FloatingActionButton(
                              backgroundColor: Colors.white38,
                              child: Icon(
                                Icons.arrow_back,
                                color: Colors.black,
                                size: 30,
                              ),

                              onPressed: () {
                                Navigator.pop(context);
                                print("Favorite button clicked!");
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                movieDetails['title'],
                                style: TextStyle(
                                  fontSize: 35,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Icon(Icons.bookmark_add_outlined),
                            Icon(Icons.share),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.red, size: 20),
                            SizedBox(width: 10),
                            Text(
                              movieDetails["vote_average"].toString(),
                              style: TextStyle(color: Colors.red),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: Colors.red,
                              size: 20,
                            ),
                            Expanded(
                              child: Text(
                                movieDetails['release_date'],
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 1.5,
                                  color: Colors.red,
                                ),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                movieDetails["original_language"],
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 1.5,
                                  color: Colors.red,
                                ),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                movieDetails['vote_count'].toString(),
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          movieDetails['overview'],
                          style: TextStyle(color: Colors.white, fontSize: 19),
                        ),
                        SizedBox(height: 30),
                        SizedBox(
                          height: 120,
                          child: ListView.separated(
                            itemCount: 10,
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            separatorBuilder: (context, index) =>
                                SizedBox(width: 30),
                            itemBuilder: (context, index) {
                              return getActorRow();
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Row getActorRow() {
    return Row(
      children: [
        SizedBox(
          width: 100,
          height: 100,
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(60),
            child: Image.network(
              'https://image.tmdb.org/t/p/w500${movieDetails['backdrop_path']}',
              height: double.maxFinite,
              width: double.maxFinite,
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(width: 15),
        Text(
          movieDetails["original_title"],
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ],
    );
  }
}
