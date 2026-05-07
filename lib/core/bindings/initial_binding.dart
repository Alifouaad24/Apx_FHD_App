import 'package:get/get.dart';
import '../storage_service.dart';
import '../api_client.dart';
import '../../repositories/auth_repository.dart';
import 'package:fhd/features/splash/controller/splash_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiClient>(ApiClient.create(), permanent: true);

    Get.put<AuthRepository>(
      AuthRepository(Get.find<ApiClient>(), Get.find<StorageService>()),
      permanent: true,
    );

    Get.put<SplashController>(
      SplashController(),
      permanent: true,
    );
  }
}