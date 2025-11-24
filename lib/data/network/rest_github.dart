import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:untitled1/data/models/github.dart';

part 'rest_github.g.dart';

@RestApi(baseUrl: "https://api.github.com/")
abstract class RestGithub {
  factory RestGithub(Dio dio, {String? baseUrl}) = _RestGithub;

  @GET("users") // ✅ كيعني https://api.github.com/users
  Future<List<Github>> getUsers();
}
