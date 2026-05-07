import 'package:fhd/core/storage_service.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class HomeController extends GetxController {

  final StorageService storage = Get.find();
  String get username => storage.getString('user_name') ?? 'Guest';

  void logout() {
    storage.remove('user_name');
    storage.remove('token');
    storage.remove('user_id');
    Get.offAllNamed(Routes.login);
  }
}
