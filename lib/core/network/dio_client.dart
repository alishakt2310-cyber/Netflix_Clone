import 'package:dio/dio.dart';

class DioClient {
  static final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: "https://api.themoviedb.org/3",
            connectTimeout: Duration(seconds: 15),
            receiveTimeout: Duration(seconds: 15),
            headers: {
              "accept": "application/json",
              "Authorization": "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmNGEwODc1ZGUyYzI0YTZmZWIwYzQ3MmZlNWFmYjMwOCIsIm5iZiI6MTc5NjI3MTgyNC42NTQsInN1YiI6IjZiMTBlZWQwNjdhYzkzMjU1MTkyM2NkNyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.MBRXfW_XUkN5foSW60n1-QWEYneLb9KOl0QB9TV8ro8",
            },
          ),
        )
        ..interceptors.add(
          LogInterceptor(
            request: true,
            requestHeader: false,
            requestBody: false,
            responseHeader: false,
            responseBody: false,
            error: true,
          ),
        );
}
