import 'package:fhd/repositories/auth_repository.dart';
import 'package:fhd/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final AuthRepository authRepository = Get.find();

  @override
  void onInit() {
    super.onInit();
    checkAuth();
  }

  void checkAuth() async {
    await Future.delayed(const Duration(seconds: 2));
    Get.offAllNamed(Routes.home);
    //  final res = await authRepository.getMyData();
    // res.fold(
    //   (failure) {
    //     Get.offAllNamed(Routes.login);
    //   },
    //   (username) {
    //     Get.offAllNamed(Routes.home);
    //   },
    // );
  }
}