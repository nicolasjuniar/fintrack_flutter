import 'package:fintrack_flutter/data/api/fintrack_api.dart';
import 'package:fintrack_flutter/data/request/auth_request.dart';
import 'package:fintrack_flutter/data/response/auth_response.dart';
import 'package:fintrack_flutter/data/response/base_response.dart';
import 'package:fintrack_flutter/data/response/get_transactions_response.dart';

class FintrackRepository {
  final FintrackApi api;

  FintrackRepository(this.api);

  Future<BaseResponse<AuthResponse>> register(
    String username,
    String password,
  ) async {
    final request = AuthRequest(username: username, password: password);

    return await api.register(request);
  }

  Future<BaseResponse<AuthResponse>> login(
    String username,
    String password,
  ) async {
    final request = AuthRequest(username: username, password: password);

    return await api.login(request);
  }

  Future<BaseResponse<GetTransactionsResponse>> getTransactions() async {
    return await api.getTransactions();
  }
}
