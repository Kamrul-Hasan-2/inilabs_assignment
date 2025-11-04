import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../repository/github_repository.dart';
import '../utils/pref_const.dart';
import '../utils/functions.dart';
import '../utils/toast_util.dart';
import '../utils/navigator_services.dart';
import '../view/home_screen/home_screen.dart';

class UserInputController extends GetxController {
  final NavigatorServices _navigatorServices = NavigatorServices();
  final GitHubRepository _repository = GitHubRepository();
  
  final TextEditingController usernameController = TextEditingController();
  var isLoading = false.obs;

  _showProgressBar() {
    isLoading.value = true;
    update();
  }

  _hideProgressBar() {
    isLoading.value = false;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    _loadSavedUsername();
  }

  void _loadSavedUsername() {
    final savedUsername = Pref.getUsername();
    if (savedUsername != null && savedUsername.isNotEmpty) {
      usernameController.text = savedUsername;
    }
  }

  Future<void> fetchUserAndNavigate(BuildContext context) async {
    final username = usernameController.text.trim();
    
    if (username.isEmpty) {
      ToastUtil.showToast(
        text: 'Please enter a username',
        isError: true,
      );
      return;
    }

    if (!isValidUsername(username)) {
      ToastUtil.showToast(
        text: 'Please enter a valid GitHub username',
        isError: true,
      );
      return;
    }

    _showProgressBar();

    try {
      final user = await _repository.fetchUser(username);
      await Pref.saveUsername(username);
      
      _hideProgressBar();
      if (context.mounted) {
        _navigatorServices.toReplacement(
          context: context,
          widget: HomeScreen(user: user, username: username),
        );
      }
    } catch (e) {
      log(e.toString());
      _hideProgressBar();
      ToastUtil.showToast(
        text: 'Failed to fetch user: ${e.toString()}',
        isError: true,
      );
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    super.onClose();
  }
}
