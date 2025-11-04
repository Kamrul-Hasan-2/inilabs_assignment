import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../repository/github_repository.dart';
import '../model/user_model.dart';
import '../model/repository_model.dart';
import '../utils/toast_util.dart';
import '../utils/navigator_services.dart';
import '../view/repository_details/repository_details_screen.dart';
import '../view/user_input/user_input_screen.dart';
import 'user_input_controller.dart';

enum ViewType { list, grid }
enum SortType { name, date, stars, updated }

class HomeController extends GetxController {
  final GitHubRepository _repository = GitHubRepository();
  final NavigatorServices _navigatorServices = NavigatorServices();
  
  var isLoading = false.obs;
  final _repositories = <RepositoryModel>[].obs;
  final _filteredRepositories = <RepositoryModel>[].obs;
  final _viewType = ViewType.list.obs;
  final _sortType = SortType.date.obs;
  final _user = Rxn<UserModel>();
  
  List<RepositoryModel> get repositories => _filteredRepositories;
  ViewType get viewType => _viewType.value;
  SortType get sortType => _sortType.value;
  UserModel? get user => _user.value;
  
  String username = '';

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
    _initializeData();
  }

  void _initializeData() {
    final args = Get.arguments;
    if (args != null) {
      _user.value = args['user'] as UserModel?;
      username = args['username'] as String;
      fetchRepositories();
    }
  }

  void initializeWithData(UserModel user, String userName) {
    log('Initializing with user: ${user.login}, username: $userName');
    _user.value = user;
    username = userName;
    fetchRepositories();
  }

  Future<void> fetchRepositories() async {
    if (username.isEmpty) {
      log('Username is empty, cannot fetch repositories');
      return;
    }
    
    log('Fetching repositories for: $username');
    _showProgressBar();

    try {
      final repositoriesList = await _repository.fetchUserRepositories(username);
      log('Fetched ${repositoriesList.length} repositories');
      _repositories.value = repositoriesList;
      _applyFilters();
      _hideProgressBar();
    } catch (e) {
      log('Error fetching repositories: ${e.toString()}');
      _hideProgressBar();
      ToastUtil.showToast(
        text: 'Failed to fetch repositories: ${e.toString()}',
        isError: true,
      );
    }
  }

  void toggleViewType() {
    _viewType.value = _viewType.value == ViewType.list ? ViewType.grid : ViewType.list;
  }

  void changeSortType(SortType type) {
    _sortType.value = type;
    _applyFilters();
  }

  void _applyFilters() {
    List<RepositoryModel> filtered = List.from(_repositories);
    
    // Apply sorting
    switch (_sortType.value) {
      case SortType.name:
        filtered.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
        break;
      case SortType.date:
        filtered.sort((a, b) => DateTime.parse(b.createdAt).compareTo(DateTime.parse(a.createdAt)));
        break;
      case SortType.stars:
        filtered.sort((a, b) => b.stargazersCount.compareTo(a.stargazersCount));
        break;
      case SortType.updated:
        filtered.sort((a, b) => DateTime.parse(b.updatedAt).compareTo(DateTime.parse(a.updatedAt)));
        break;
    }
    
    _filteredRepositories.value = filtered;
  }

  void searchRepositories(String query) {
    if (query.isEmpty) {
      _filteredRepositories.value = List.from(_repositories);
      _applyFilters();
    } else {
      _filteredRepositories.value = _repositories
          .where((repo) =>
              repo.name.toLowerCase().contains(query.toLowerCase()) ||
              (repo.description?.toLowerCase().contains(query.toLowerCase()) ?? false))
          .toList();
    }
  }

  void navigateToDetails(BuildContext context, RepositoryModel repository) {
    _navigatorServices.to(
      context: context,
      widget: RepositoryDetailsScreen(repository: repository),
    );
  }

  Future<void> logout(BuildContext context) async {
    // Delete current controllers
    Get.delete<HomeController>();
    
    // Re-initialize UserInputController for the login screen
    if (!Get.isRegistered<UserInputController>()) {
      Get.put(UserInputController());
    }
    
    if (context.mounted) {
      _navigatorServices.toAllReplacement(
        context: context,
        widget: const UserInputScreen(),
      );
    }
  }
}
