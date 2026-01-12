import 'package:ecomapp/core/constainsts/my_colors.dart';
import 'package:ecomapp/router/route_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});

  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Create Account",
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 24),

              TextField(
                controller: _username,
                decoration: const InputDecoration(hintText: "Username"),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: _password,
                obscureText: true,
                decoration: const InputDecoration(hintText: "Password"),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: () {
                    // Fake signup success
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Account created successfully"),
                      ),
                    );

                    context.goNamed(RouteNames.MAIN_PAGE);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MyColors.primarycolor,
                  ),
                  child: const Text("Sign Up"),
                ),
              ),

              const SizedBox(height: 16),

              TextButton(
                onPressed: () => context.goNamed(RouteNames.LOGIN),
                child: const Text("Already have an account? Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
