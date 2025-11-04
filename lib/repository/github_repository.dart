import '../api_services/api_service.dart';
import '../api_services/base_service.dart';
import '../model/user_model.dart';
import '../model/repository_model.dart';
import '../utils/app_config.dart';

class GitHubRepository {
  final BaseService _apiService = ApiService();

  // Fetch user information
  Future<UserModel> fetchUser(String username) async {
    final url = AppConfig.getUserUrl(username);
    dynamic response = await _apiService.getGetResponse(url);
    return UserModel.fromJson(response);
  }

  // Fetch user repositories
  Future<List<RepositoryModel>> fetchUserRepositories(String username) async {
    final url = AppConfig.getUserReposUrl(username);
    dynamic response = await _apiService.getGetResponse(url);
    
    List<RepositoryModel> repositories = [];
    if (response is List) {
      response.forEach((v) {
        repositories.add(RepositoryModel.fromJson(v));
      });
    }
    return repositories;
  }
}
