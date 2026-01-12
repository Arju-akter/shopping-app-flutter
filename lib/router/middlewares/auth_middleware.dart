import 'dart:async';

import 'package:ecomapp/datasources/token_datasources.dart';
import 'package:ecomapp/router/route_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthMiddleware {
  static FutureOr<String?> guardwithlogin() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    TokenDatasource tokenDatasource = TokenDatasource(sharedPreferences);

    if ((await tokenDatasource.get()) == null) {
      return RouteNames.LOGIN;
    }

    return null;
  }
}
