import 'package:get/get.dart';
import 'package:inilabs_assignment/view_model/repository_details_controller.dart';
import 'package:inilabs_assignment/view_model/user_input_controller.dart';
import '../view_model/home_controller.dart';
import '../view_model/theme_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<ThemeController>(() => ThemeController(), fenix: true);
    Get.lazyPut<RepositoryDetailsController>(() => RepositoryDetailsController(), fenix: true);
    Get.lazyPut<ThemeController>(() => ThemeController(), fenix: true);
    Get.lazyPut<UserInputController>(() => UserInputController(), fenix: true);
    Get.lazyPut<ThemeController>(() => ThemeController(), fenix: true);
    Get.lazyPut<RepositoryDetailsController>(() => RepositoryDetailsController(), fenix: true);
  }
}
