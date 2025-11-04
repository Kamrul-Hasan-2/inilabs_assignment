class RepositoryModel {
  final int id;
  final String name;
  final String fullName;
  final String? description;
  final bool private;
  final String htmlUrl;
  final String? language;
  final int stargazersCount;
  final int watchersCount;
  final int forksCount;
  final int openIssuesCount;
  final String createdAt;
  final String updatedAt;
  final String? pushedAt;
  final int size;
  final String? defaultBranch;
  final bool fork;
  final bool archived;
  final String? license;
  final List<String> topics;

  RepositoryModel({
    required this.id,
    required this.name,
    required this.fullName,
    this.description,
    required this.private,
    required this.htmlUrl,
    this.language,
    required this.stargazersCount,
    required this.watchersCount,
    required this.forksCount,
    required this.openIssuesCount,
    required this.createdAt,
    required this.updatedAt,
    this.pushedAt,
    required this.size,
    this.defaultBranch,
    required this.fork,
    required this.archived,
    this.license,
    this.topics = const [],
  });

  factory RepositoryModel.fromJson(Map<String, dynamic> json) {
    return RepositoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      fullName: json['full_name'] ?? '',
      description: json['description'],
      private: json['private'] ?? false,
      htmlUrl: json['html_url'] ?? '',
      language: json['language'],
      stargazersCount: json['stargazers_count'] ?? 0,
      watchersCount: json['watchers_count'] ?? 0,
      forksCount: json['forks_count'] ?? 0,
      openIssuesCount: json['open_issues_count'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      pushedAt: json['pushed_at'],
      size: json['size'] ?? 0,
      defaultBranch: json['default_branch'],
      fork: json['fork'] ?? false,
      archived: json['archived'] ?? false,
      license: json['license'] != null ? json['license']['name'] : null,
      topics: json['topics'] != null ? List<String>.from(json['topics']) : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'full_name': fullName,
      'description': description,
      'private': private,
      'html_url': htmlUrl,
      'language': language,
      'stargazers_count': stargazersCount,
      'watchers_count': watchersCount,
      'forks_count': forksCount,
      'open_issues_count': openIssuesCount,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'pushed_at': pushedAt,
      'size': size,
      'default_branch': defaultBranch,
      'fork': fork,
      'archived': archived,
      'license': license,
      'topics': topics,
    };
  }

  // Helper method to get formatted size
  String get formattedSize {
    if (size < 1024) {
      return '$size KB';
    } else {
      return '${(size / 1024).toStringAsFixed(2)} MB';
    }
  }
}
