import 'package:ecomapp/models/product_model.dart';
import 'package:ecomapp/pages/details_page/ui/details_page.dart';
import 'package:ecomapp/pages/login_page.dart';
import 'package:ecomapp/pages/sign_up_page.dart';
import 'package:ecomapp/pages/main_page/ui/main_page.dart';
import 'package:go_router/go_router.dart';

class Routemanager {
  static final routeconfig = GoRouter(
    initialLocation: RouteNames.MAIN_PAGE, // ✅ App start → MainPage
    routes: [
      /// MAIN PAGE
      GoRoute(
        name: RouteNames.MAIN_PAGE,
        path: RouteNames.MAIN_PAGE,
        builder: (context, state) => const MainPage(),
        routes: [
          GoRoute(
            name: RouteNames.DETAILS,
            path: RouteNames.DETAILS,
            builder: (context, state) =>
                DetailsPage(product: state.extra as ProductModel),
          ),
        ],
      ),

      /// LOGIN PAGE
      GoRoute(
        name: RouteNames.LOGIN,
        path: RouteNames.LOGIN,
        builder: (context, state) => Loginpage(),
      ),

      /// SIGNUP PAGE
      GoRoute(
        name: RouteNames.SIGNUP,
        path: RouteNames.SIGNUP,
        builder: (context, state) => SignupPage(),
      ),
    ],
  );
}

abstract class RouteNames {
  static String MAIN_PAGE = '/main';
  static String LOGIN = '/';
  static String SIGNUP = '/signup';
  static String DETAILS = 'details';
}
