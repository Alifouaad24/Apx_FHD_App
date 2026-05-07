import 'package:fhd/core/storage_service.dart';
import 'package:fhd/features/auth/views/Register_view.dart';
import 'package:fhd/features/home/binding/home_binding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/bindings/initial_binding.dart';
import 'core/app_theme.dart';
import 'features/auth/bindings/auth_binding.dart';
import 'features/auth/views/login_page.dart';
import 'features/home/views/home_page.dart';
import 'features/splash/views/splash_page.dart';
import 'routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await StorageService.init();
  Get.put<StorageService>(storage, permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'FHD',
          theme: AppTheme.light(),
          initialBinding: InitialBinding(),
          initialRoute: Routes.splash,
          debugShowCheckedModeBanner: false,
          getPages: [
            GetPage(name: Routes.splash, page: () => const SplashPage()),
            GetPage(
              name: Routes.login,
              page: () => LoginPage(),
              binding: AuthBinding(),
            ),
            GetPage(
              name: Routes.register,
              page: () => RegisterScreen(),
              binding: AuthBinding(),
            ),
            GetPage(name: Routes.home, page: () => HomePage(), binding: HomeBinding()),
          ],
        );
      },
    );
  }
}
