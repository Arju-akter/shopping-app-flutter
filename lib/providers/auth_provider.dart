import 'dart:convert';
import 'package:ecomapp/datasources/token_datasources.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool isLoading = false;
  bool hasError = false;
  String? errorMessage;

  Future<bool> login(String username, String password) async {
    isLoading = true;
    hasError = false;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse("https://fakestoreapi.com/auth/login"),
        headers: {
          "Content-Type": "application/json", // ✅ VERY IMPORTANT
        },
        body: jsonEncode({"username": username, "password": password}),
      );

      if (response.statusCode == 200) {
        final token = jsonDecode(response.body)["token"];

        final sp = await SharedPreferences.getInstance();
        final tokenDs = TokenDatasource(sp);
        await tokenDs.save(token);

        isLoading = false;
        notifyListeners();
        return true;
      } else {
        hasError = true;
        errorMessage = "Invalid username or password";
      }
    } catch (e) {
      hasError = true;
      errorMessage = "Something went wrong";
    }

    isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> logout() async {
    final sp = await SharedPreferences.getInstance();
    final tokenDs = TokenDatasource(sp);
    return await tokenDs.delete();
  }
}
