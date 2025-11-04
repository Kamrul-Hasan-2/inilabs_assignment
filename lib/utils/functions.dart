import 'package:intl/intl.dart';

/// Format a number with commas for thousands
String formatNumber(int number) {
  final formatter = NumberFormat('#,###');
  return formatter.format(number);
}

/// Format a date to a readable string
String formatDate(dynamic date) {
  if (date == null) return 'N/A';
  
  DateTime? dateTime;
  if (date is String) {
    try {
      dateTime = DateTime.parse(date);
    } catch (e) {
      return date;
    }
  } else if (date is DateTime) {
    dateTime = date;
  } else {
    return 'N/A';
  }
  
  final formatter = DateFormat('MMM dd, yyyy');
  return formatter.format(dateTime);
}

/// Format a date to relative time (e.g., "2 days ago")
String formatRelativeTime(DateTime? date) {
  if (date == null) return 'N/A';
  
  final now = DateTime.now();
  final difference = now.difference(date);
  
  if (difference.inDays > 365) {
    final years = (difference.inDays / 365).floor();
    return '$years ${years == 1 ? 'year' : 'years'} ago';
  } else if (difference.inDays > 30) {
    final months = (difference.inDays / 30).floor();
    return '$months ${months == 1 ? 'month' : 'months'} ago';
  } else if (difference.inDays > 0) {
    return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
  } else if (difference.inHours > 0) {
    return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
  } else if (difference.inMinutes > 0) {
    return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
  } else {
    return 'Just now';
  }
}

/// Validate GitHub username format
bool isValidUsername(String username) {
  // GitHub username rules:
  // - May only contain alphanumeric characters or single hyphens
  // - Cannot begin or end with a hyphen
  // - Maximum 39 characters
  final regex = RegExp(r'^[a-zA-Z0-9]([a-zA-Z0-9-]{0,37}[a-zA-Z0-9])?$');
  return regex.hasMatch(username);
}

/// Get color for programming language
String getLanguageColor(String? language) {
  if (language == null) return '#808080';
  
  final colors = {
    'Dart': '#00B4AB',
    'JavaScript': '#F7DF1E',
    'TypeScript': '#3178C6',
    'Python': '#3776AB',
    'Java': '#007396',
    'Kotlin': '#7F52FF',
    'Swift': '#FA7343',
    'Go': '#00ADD8',
    'Rust': '#000000',
    'C++': '#00599C',
    'C': '#A8B9CC',
    'C#': '#239120',
    'PHP': '#777BB4',
    'Ruby': '#CC342D',
    'HTML': '#E34F26',
    'CSS': '#1572B6',
    'Shell': '#89E051',
    'Vue': '#4FC08D',
    'React': '#61DAFB',
  };
  
  return colors[language] ?? '#808080';
}
