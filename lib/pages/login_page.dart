import 'package:ecomapp/core/constainsts/my_colors.dart';
import 'package:ecomapp/core/widgets/my_app_bar.dart';
import 'package:ecomapp/providers/auth_provider.dart';
import 'package:ecomapp/router/route_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatelessWidget {
  Loginpage({super.key});

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Myappbar(),
              _LogoSection(),
              _LoginForm(
                usernameController: _usernameController,
                passwordController: _passwordController,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------- LOGO SECTION ---------------- */

class _LogoSection extends StatelessWidget {
  const _LogoSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Center(
        child: Image.asset("assets/graphics/common/logo.png", width: 180.w),
      ),
    );
  }
}

/* ---------------- LOGIN FORM ---------------- */

class _LoginForm extends StatelessWidget {
  final TextEditingController usernameController;
  final TextEditingController passwordController;

  const _LoginForm({
    required this.usernameController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label("User Name"),
        _inputField(
          controller: usernameController,
          hint: "Enter your username",
        ),

        SizedBox(height: 20.h),

        _label("Password"),
        _inputField(
          controller: passwordController,
          hint: "Enter your password",
          obscure: true,
        ),

        SizedBox(height: 20.h),

        /// ERROR MESSAGE
        if (authProvider.hasError)
          Center(
            child: Text(
              authProvider.errorMessage ?? "Login failed",
              style: const TextStyle(color: Colors.red),
            ),
          ),

        SizedBox(height: 20.h),

        /// LOGIN BUTTON
        SizedBox(
          width: double.infinity,
          height: 56.h,
          child: ElevatedButton(
            onPressed: authProvider.isLoading
                ? null
                : () async {
                    final success = await authProvider.login(
                      usernameController.text.trim(),
                      passwordController.text.trim(),
                    );

                    if (success && context.mounted) {
                      context.goNamed(RouteNames.MAIN_PAGE);
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: MyColors.primarycolor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40.r),
              ),
            ),
            child: authProvider.isLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : Text(
                    "Login",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),

        SizedBox(height: 16.h),

        /// SIGNUP BUTTON
        SizedBox(
          width: double.infinity,
          height: 56.h,
          child: ElevatedButton(
            onPressed: () {
              context.goNamed(RouteNames.MAIN_PAGE);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: MyColors.secondarycolor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40.r),
              ),
            ),
            child: Text(
              "Create New Account",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /* ---------------- UI HELPERS ---------------- */

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: MyColors.inputBackground,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
