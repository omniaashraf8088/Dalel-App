part of 'routers_expert_app.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) =>  OnBoardingScreen());
      case Routes.signUp:
        return MaterialPageRoute(builder: (_) =>  SignUpScreens());
        case Routes.signIn:
        return MaterialPageRoute(builder: (_) => SignInScreens());
         case Routes.profilePic:
        return MaterialPageRoute(builder: (_) => ProfileScreen());


      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
