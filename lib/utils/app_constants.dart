import 'package:flutter/material.dart';

class AppColors {
  // Light Theme Colors
  static const Color lightPrimary = Color(0xFF2196F3);
  static const Color lightSecondary = Color(0xFF03DAC6);
  static const Color lightBackground = Color(0xFFF5F5F5);
  static const Color lightSurface = Colors.white;
  static const Color lightError = Color(0xFFB00020);
  
  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFF90CAF9);
  static const Color darkSecondary = Color(0xFF03DAC6);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkError = Color(0xFFCF6679);
  
  // Programming Language Colors
  static const Map<String, Color> languageColors = {
    'Dart': Color(0xFF00B4AB),
    'JavaScript': Color(0xFFF7DF1E),
    'TypeScript': Color(0xFF3178C6),
    'Python': Color(0xFF3776AB),
    'Java': Color(0xFFB07219),
    'Kotlin': Color(0xFFA97BFF),
    'Swift': Color(0xFFFA7343),
    'Go': Color(0xFF00ADD8),
    'Rust': Color(0xFFDEA584),
    'C++': Color(0xFFF34B7D),
    'C#': Color(0xFF178600),
    'Ruby': Color(0xFF701516),
    'PHP': Color(0xFF4F5D95),
    'HTML': Color(0xFFE34C26),
    'CSS': Color(0xFF563D7C),
  };
  
  static Color getLanguageColor(String language) {
    return languageColors[language] ?? Colors.grey;
  }
}

class AppConstants {
  static const String appName = 'GitHub Repo Viewer';
  static const Duration defaultTimeout = Duration(seconds: 60);
  static const int maxRepositoriesPerPage = 30;
}

class AppStrings {
  static const String enterUsername = 'Enter GitHub Username';
  static const String usernameHint = 'Enter username (e.g., torvalds)';
  static const String continueButton = 'Continue';
  static const String logout = 'Logout';
  static const String repositories = 'Repositories';
  static const String repositoryDetails = 'Repository Details';
  static const String searchRepositories = 'Search repositories...';
  static const String noRepositoriesFound = 'No repositories found';
  static const String error = 'Error';
  static const String success = 'Success';
  static const String loading = 'Loading...';
  
  // Error Messages
  static const String enterUsernameError = 'Please enter a username';
  static const String invalidUsernameError = 'Please enter a valid GitHub username';
  static const String fetchUserError = 'Failed to fetch user';
  static const String fetchRepositoriesError = 'Failed to fetch repositories';
  static const String noInternetError = 'No internet connection';
  
  // Confirmation Messages
  static const String logoutConfirmation = 'Are you sure you want to logout?';
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
}
