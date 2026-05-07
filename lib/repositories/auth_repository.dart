import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fhd/core/storage_service.dart';
import '../core/failure.dart';
import '../models/user.dart';
import '../core/api_client.dart';

class AuthRepository {
  final ApiClient api;
  final StorageService storage;

  AuthRepository(this.api, this.storage);

  Future<Either<Failure, String>> register(
    String UserName,
    String email,
    String password,
  ) async {
    try {
      final resp = await api.dio.post(
        'Account/Register',
        data: {'userName': UserName, 'email': email, 'password': password},
      );
      final data = resp.data as Map<String, dynamic>;
      final token = data['token'] as String? ?? '';
      final message = data['message'] as String? ?? 'Registration successful';

      await storage.setString('token', token);
      return Right(message);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  Future<Either<Failure, LoginResponse>> login(
    String email,
    String password,
  ) async {
    try {
      final resp = await api.dio.post(
        'Account/Login',
        data: {'email': email, 'password': password},
      );
      final data = resp.data as Map<String, dynamic>;
      final user = User.fromJson(data['user'] ?? {});
      // store minimal user info locally (example)
      if (user.id.isNotEmpty) {
        await storage.setString('user_id', user.id);
      }
      final token = data['token'] as String? ?? '';
      final message = data['message'] as String? ?? 'Login successful';
      final businesses = data['businesses'] as List<dynamic>? ?? [];
      final loginResponse = LoginResponse(
        message: message,
        user: user,
        token: token,
        businesses: businesses,
      );

      await storage.setString('token', token);
      await storage.setString('user_id', user.id);
      await storage.setString('user_name', user.userName.replaceAll('-', ' '));
      return Right(loginResponse);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  Future<Either<Failure, String>> getMyData() async {
    try {
      var token = await storage.getString('token');
      final resp = await api.dio.get(
        'Account/GetMyData',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      final data = resp.data as Map<String, dynamic>;
      final username = data['userName'] ?? 'userName';
      return Right(username);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  // Future<Either<Failure, User>> getCurrentUser() async {
  //   try {
  //     final resp = await api.dio.get('/current_user');
  //     final data = resp.data as Map<String, dynamic>;
  //     final user = User.fromJson(data['user'] ?? {});
  //     return Right(user);
  //   } catch (e) {
  //     return Left(Failure(e.toString()));
  //   }
  // }
}
