import 'package:fintrack_flutter/core/network/dio_client.dart';
import 'package:fintrack_flutter/data/api/fintrack_api.dart';
import 'package:fintrack_flutter/data/repository/fintrack_repository.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  String? usernameError;
  String? passwordError;
  String? confirmError;

  bool isFormValid = false;
  bool isLoading = false;

  bool isPasswordHidden = true;
  bool isConfirmHidden = true;

  late final FintrackRepository repository;

  @override
  void initState() {
    super.initState();

    repository = FintrackRepository(FintrackApi(DioClient.dio));

    usernameController.addListener(validate);
    passwordController.addListener(validate);
    confirmController.addListener(validate);
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  /// VALIDATION
  void validate() {
    final username = usernameController.text;
    final password = passwordController.text;
    final confirm = confirmController.text;

    String? uError;
    String? pError;
    String? cError;

    if (username.isNotEmpty && username.length < 3) {
      uError = "Minimal 3 karakter";
    }

    if (password.isNotEmpty && password.length < 6) {
      pError = "Minimal 6 karakter";
    }

    if (confirm.isNotEmpty && confirm != password) {
      cError = "Password tidak sama";
    }

    final valid =
        username.length >= 3 && password.length >= 6 && confirm == password;

    setState(() {
      usernameError = uError;
      passwordError = pError;
      confirmError = cError;
      isFormValid = valid;
    });
  }

  /// REGISTER (FINAL - pakai .closed)
  Future<void> register() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    setState(() => isLoading = true);

    try {
      final result = await repository.register(username, password);

      if (!mounted) return;

      setState(() => isLoading = false);

      final message = result.message;
      final token = result.data?.token;

      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(message ?? ""),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 1),
          ),
        ).closed.then((_) async {
          if (!mounted) return;

          // 🔐 simpan token ke Hive (kalau ada)
          if (token != null && token.isNotEmpty) {
            final box = Hive.box('myBox');
            await box.put('token', token);
          }

          Navigator.pushReplacementNamed(context, "/dashboard");
        });
    } on DioException catch (e) {
      if (!mounted) return;

      setState(() => isLoading = false);

      final message = e.response?.data?["message"] ?? "Terjadi kesalahan";

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// MAIN UI
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff4facfe), Color(0xff00f2fe)],
              ),
            ),
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const Icon(Icons.person_add, size: 60),
                        const SizedBox(height: 16),

                        const Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 24),

                        /// USERNAME
                        TextField(
                          controller: usernameController,
                          decoration: InputDecoration(
                            labelText: "Username",
                            errorText: usernameError,
                            prefixIcon: const Icon(Icons.person),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        /// PASSWORD
                        TextField(
                          controller: passwordController,
                          obscureText: isPasswordHidden,
                          decoration: InputDecoration(
                            labelText: "Password",
                            errorText: passwordError,
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(
                                isPasswordHidden
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  isPasswordHidden = !isPasswordHidden;
                                });
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        /// CONFIRM PASSWORD
                        TextField(
                          controller: confirmController,
                          obscureText: isConfirmHidden,
                          decoration: InputDecoration(
                            labelText: "Confirm Password",
                            errorText: confirmError,
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              icon: Icon(
                                isConfirmHidden
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  isConfirmHidden = !isConfirmHidden;
                                });
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        /// BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: (isFormValid && !isLoading)
                                ? register
                                : null,
                            child: const Text("Register"),
                          ),
                        ),

                        const SizedBox(height: 12),

                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Back to Login"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          /// LOADING OVERLAY
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}
