import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/auth.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  // Auth endpoints
  @POST('/auth/login')
  Future<Auth> login(@Body() Map<String, dynamic> credentials);

  @POST('/auth/register')
  Future<Auth> register(@Body() Map<String, dynamic> userData);

  @POST('/auth/refresh')
  Future<Auth> refreshToken(@Body() Map<String, dynamic> refreshToken);

  @POST('/auth/logout')
  Future<void> logout();

  @POST('/auth/forgot-password')
  Future<void> forgotPassword(@Body() Map<String, dynamic> data);

  // Task endpoints
  @GET('/tasks')
  Future<List<Task>> getTasks();

  @GET('/tasks/{id}')
  Future<Task> getTask(@Path('id') int id);

  @POST('/tasks')
  Future<Task> createTask(@Body() Task task);

  @PUT('/tasks/{id}')
  Future<Task> updateTask(@Path('id') int id, @Body() Task task);

  @DELETE('/tasks/{id}')
  Future<void> deleteTask(@Path('id') int id);

  // Coach endpoints
  @POST('/coach/message')
  Future<Map<String, dynamic>> sendMessage(
    @Body() Map<String, dynamic> message,
  );
}
