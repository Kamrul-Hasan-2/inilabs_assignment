import 'package:get/get.dart';
import '../model/repository_model.dart';

class RepositoryDetailsController extends GetxController {
  final _repository = Rxn<RepositoryModel>();
  
  RepositoryModel? get repository => _repository.value;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
  }

  void _initializeData() {
    final args = Get.arguments;
    if (args != null) {
      _repository.value = args['repository'] as RepositoryModel?;
    }
  }
}
