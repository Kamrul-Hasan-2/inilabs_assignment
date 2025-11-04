import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../view_model/home_controller.dart';
import '../../../view_model/theme_controller.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    final themeController = Get.find<ThemeController>();

    return AppBar(
      
       title: const Text('Repositories'),
       centerTitle: false,
       
      actions: [
        // View Toggle (Grid/List)
        Obx(() => IconButton(
              icon: Icon(
                controller.viewType == ViewType.list
                    ? Icons.grid_view
                    : Icons.view_list,
              ),
              onPressed: controller.toggleViewType,
              tooltip: controller.viewType == ViewType.list
                  ? 'Grid View'
                  : 'List View',
            )),
        
        // Sort Menu
        PopupMenuButton<SortType>(
          icon: const Icon(Icons.sort),
          tooltip: 'Sort',
          onSelected: controller.changeSortType,
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: SortType.name,
              child: Text('Sort by Name'),
            ),
            const PopupMenuItem(
              value: SortType.date,
              child: Text('Sort by Date Created'),
            ),
            const PopupMenuItem(
              value: SortType.stars,
              child: Text('Sort by Stars'),
            ),
            const PopupMenuItem(
              value: SortType.updated,
              child: Text('Sort by Last Updated'),
            ),
          ],
        ),
        
        // Theme Toggle (Dark/Light Mode)
        Obx(() => IconButton(
              icon: Icon(
                themeController.isDarkMode
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
              onPressed: themeController.toggleTheme,
              tooltip: 'Toggle Theme',
            )),
        
        // Logout
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            showDialog(
              context: context,
              builder: (dialogContext) => AlertDialog(
                title: const Text('Logout'),
                content: const Text('Are you sure you want to logout?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      controller.logout(context);
                    },
                    child: const Text('Logout'),
                  ),
                ],
              ),
            );
          },
          tooltip: 'Logout',
        ),
      ],
    );
  }
}
