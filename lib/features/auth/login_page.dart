import 'package:fintrack_flutter/core/network/dio_client.dart';
import 'package:fintrack_flutter/data/api/fintrack_api.dart';
import 'package:fintrack_flutter/data/repository/fintrack_repository.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  bool isPasswordHidden = true;

  bool isFormValid = false;

  late final FintrackRepository repository;

  @override
  void initState() {
    super.initState();

    repository = FintrackRepository(FintrackApi(DioClient.dio));

    usernameController.addListener(validate);
    passwordController.addListener(validate);
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  /// 🔥 VALIDATION (simple: tidak boleh kosong)
  void validate() {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    final valid = username.isNotEmpty && password.isNotEmpty;

    setState(() {
      isFormValid = valid;
    });
  }

  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    setState(() => isLoading = true);

    try {
      final result = await repository.login(username, password);

      if (!mounted) return;

      setState(() => isLoading = false);

      final message = result.message;
      final token = result.data?.token;

      ScaffoldMessenger.of(context)
          .showSnackBar(
            SnackBar(
              content: Text(message ?? ""),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 1),
            ),
          )
          .closed
          .then((_) async {
            if (!mounted) return;

            final box = Hive.box('myBox');
            await box.put('token', token);

            Navigator.pushReplacementNamed(context, "/dashboard");
          });
    } on DioException catch (e) {
      if (!mounted) return;

      setState(() => isLoading = false);

      final message = e.response?.data?["message"] ?? "Terjadi kesalahan";

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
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
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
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
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.account_balance_wallet,
                          size: 60,
                          color: Colors.blue,
                        ),
                        const SizedBox(height: 16),

                        const Text(
                          "Fintrack",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 24),

                        /// USERNAME
                        TextField(
                          controller: usernameController,
                          decoration: InputDecoration(
                            labelText: "Username",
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
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(
                                isPasswordHidden
                                    ? Icons.visibility_off
                                    : Icons.visibility,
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

                        const SizedBox(height: 24),

                        /// BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: (isFormValid && !isLoading)
                                ? login
                                : null, // 🔥 disable kalau kosong
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Login",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Belum punya akun? "),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, "/register");
                              },
                              child: const Text(
                                "Register",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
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
