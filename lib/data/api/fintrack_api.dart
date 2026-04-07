import 'package:dio/dio.dart';
import 'package:fintrack_flutter/data/request/auth_request.dart';
import 'package:fintrack_flutter/data/response/auth_response.dart';
import 'package:fintrack_flutter/data/response/base_response.dart';
import 'package:fintrack_flutter/data/response/get_transactions_response.dart';
import 'package:fintrack_flutter/data/response/get_profile_response.dart';

class FintrackApi {
  final Dio dio;

  FintrackApi(this.dio);

  Future<BaseResponse<AuthResponse>> register(AuthRequest request) async {
    final response = await dio.post("/register", data: request.toJson());

    return BaseResponse.fromJson(
      response.data,
      (json) => AuthResponse.fromJson(json),
    );
  }

  Future<BaseResponse<AuthResponse>> login(AuthRequest request) async {
    final response = await dio.post("/login", data: request.toJson());

    return BaseResponse.fromJson(
      response.data,
      (json) => AuthResponse.fromJson(json),
    );
  }

  Future<BaseResponse<GetTransactionsResponse>> getTransactions() async {
    final response = await dio.get("/transactions");

    return BaseResponse.fromJson(
      response.data,
      (json) => GetTransactionsResponse.fromJson(json),
    );
  }

  Future<BaseResponse<GetProfileResponse>> getProfile() async {
    final response = await dio.get("/profile");

    return BaseResponse.fromJson(
      response.data,
      (json) => GetProfileResponse.fromJson(json),
    );
  }
}
