import 'package:fhd/features/home/views/accourdion_page.dart';
import 'package:fhd/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (ctrl) => Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.secondary,
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hello, ',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              ctrl.username,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ctrl.username != 'Guest'
                          ? ElevatedButton(
                              onPressed: ctrl.logout,
                              child: const Text('Logout'),
                            )
                          : ElevatedButton(
                              onPressed: () => Get.toNamed(Routes.login),
                              child: const Text('Login'),
                            ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Card(
                child: Column(
                  children: [
                    buildTile(
                      context,
                      Icons.flag,
                      'السعودية',
                      () => Get.to(() => CountryPage(country: 'السعودية')),
                    ),
                    buildTile(
                      context,
                      Icons.flag,
                      'الإمارات',
                      () => Get.to(() => CountryPage(country: 'الإمارات')),
                    ),
                    buildTile(
                      context,
                      Icons.flag,
                      'الكويت',
                      () => Get.to(() => CountryPage(country: 'الكويت')),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Card(
                child: Column(
                  children: [
                    buildTile(context, Icons.message, 'تواصل معنا', () {}),
                    buildTile(context, Icons.local_shipping, 'تتبع طلب', () {}),
                    buildTile(
                      context,
                      Icons.attach_money,
                      'أسعار الشحن',
                      () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTile(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Icon(icon, color: Colors.white, size: 20),
      ),
      title: Text(title),
      trailing: const Icon(Icons.chevron_left),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }
}
