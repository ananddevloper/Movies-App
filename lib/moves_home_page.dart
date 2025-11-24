import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:moves_app/movies_details_page.dart';

class AllMovies extends StatefulWidget {
  const AllMovies({super.key});

  @override
  State<AllMovies> createState() => _AllMoviesState();
}

class _AllMoviesState extends State<AllMovies> {
  List<Map<String, dynamic>> moviesDetails = [];
bool loading = false;
  Future<void>fatchMovies() async {
    var headers = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIzZjcxYzU2MDRhNWRlNjZlYjYyZjM1MjYzYjZhMjY4MiIsIm5iZiI6MTc2Mzc5NjAxNy44MjIsInN1YiI6IjY5MjE2NDMxN2YxZWM0OWE1NmEzYWMyYiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.o9BJ2GNl3lIL-1DOeLVrpBC3UVrBGf_2iO2yw7ksi_k',
      'accept': 'application/json',
    };
    Uri uri = Uri.parse(
      'https://api.themoviedb.org/3/trending/movie/day?language=en-US',
    );
    print(uri.toString());

    Response response = await get(uri, headers: headers);
    Map data = jsonDecode(response.body);
    List resultList = data["results"];
    print(resultList);

    moviesDetails=  resultList.map((e) => e as Map<String, dynamic>).toList();
    setState(() {
      bool loading = true;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    fatchMovies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Hollywood', style: TextStyle(color: Colors.yellow)),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.55,
            crossAxisSpacing: 2,
            mainAxisSpacing: 2,
          ),
          itemCount: moviesDetails.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        MoviesDetails(movieId: moviesDetails[index]['id'].toString()),
                  ),
                );
              },
              child: getMovesDetails(
                image:
                    'https://image.tmdb.org/t/p/w500${moviesDetails[index]['poster_path']}',
                title: moviesDetails[index]['title'],
                moviesQuality: moviesDetails[index]['vote_average'].toString(),
              ),
            );
          },
        ),
      ),
    );
  }

  Card getMovesDetails({
    required String image,
    required String title,
    required String moviesQuality,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(14),
      ),
      child: Stack(
        children: [
          SizedBox(
            height: double.maxFinite,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(10),
              width: double.maxFinite,
              color: Colors.black54,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 5,
            right: 5,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.yellow,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                moviesQuality,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
