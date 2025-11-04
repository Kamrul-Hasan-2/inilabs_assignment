import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inilabs_assignment/routes/app_routes.dart';
import 'package:inilabs_assignment/utils/app_theme.dart';
import 'package:inilabs_assignment/view_model/theme_controller.dart';

class GithubRepo extends StatelessWidget {
  const GithubRepo({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.put(ThemeController());
    
    return Obx(() => GetMaterialApp(
          title: 'GitHub Repo Viewer',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeController.themeMode,
          initialRoute: AppRoutes.userInput,
          getPages: AppRoutes.routes,
        ));
  }
}
