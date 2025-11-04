import 'package:get/get.dart';
import '../view/user_input/user_input_screen.dart';
import '../view_model_binding/app_binding.dart';


class AppRoutes {
  static const String userInput = '/';

  static List<GetPage> routes = [
    GetPage(
      name: userInput,
      page: () => const UserInputScreen(),
      binding: AppBinding(),
    ),
  ];
}
