import 'package:ecomapp/datasources/token_datasources.dart';
import 'package:ecomapp/router/route_manager.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homepage extends StatelessWidget {
  const Homepage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    context.goNamed(RouteNames.MAIN_PAGE);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.0,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Homepage"),
              ElevatedButton(
                onPressed: () async {
                  SharedPreferences sharedPreferences =
                      await SharedPreferences.getInstance();

                  TokenDatasource tokenDatasource =
                      TokenDatasource(sharedPreferences);
                  if (await tokenDatasource.delete()) {
                    print("Logout");
                  } else {
                    print("Loggin out failed");
                  }
                  context.goNamed(RouteNames.LOGIN);
                },
                child: Text(
                  "Logout",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
