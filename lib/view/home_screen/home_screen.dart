import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../view_model/home_controller.dart';
import '../../model/user_model.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/user_info_header.dart';
import 'widgets/repository_list_item.dart';
import 'widgets/repository_grid_item.dart';
import 'widgets/empty_repository_view.dart';

class HomeScreen extends StatefulWidget {
  final UserModel user;
  final String username;

  const HomeScreen({
    super.key,
    required this.user,
    required this.username,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final controller = Get.find<HomeController>();
    controller.initializeWithData(widget.user, widget.username);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      appBar: const HomeAppBar(),
      body: Column(
        children: [
          // User Info Header
          Obx(() {
            final user = controller.user;
            if (user == null) return const SizedBox.shrink();
            return UserInfoHeader(user: user);
          }),
          
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search repositories...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: controller.searchRepositories,
            ),
          ),
          
          // Repository List
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              
              if (controller.repositories.isEmpty) {
                return const EmptyRepositoryView();
              }
              
              return RefreshIndicator(
                onRefresh: controller.fetchRepositories,
                child: controller.viewType == ViewType.list
                    ? _buildListView(controller)
                    : _buildGridView(controller),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildListView(HomeController controller) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: controller.repositories.length,
      itemBuilder: (context, index) {
        final repo = controller.repositories[index];
        return RepositoryListItem(
          repository: repo,
          onTap: () => controller.navigateToDetails(context, repo),
        );
      },
    );
  }

  Widget _buildGridView(HomeController controller) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: controller.repositories.length,
      itemBuilder: (context, index) {
        final repo = controller.repositories[index];
        return RepositoryGridItem(
          repository: repo,
          onTap: () => controller.navigateToDetails(context, repo),
        );
      },
    );
  }
}
