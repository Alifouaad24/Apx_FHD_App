import 'package:flutter/material.dart';

class CountryPage extends StatelessWidget {
  final String country;

  const CountryPage({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(country)),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Card(
              child: Column(
                children: [
                  ExpansionTile(
                    leading: const Icon(Icons.contact_phone),
                    title: const Text('تواصل معنا'),
                    children: const [
                      ListTile(
                        title: Text('واتساب: 123456'),
                      ),
                      ListTile(
                        title: Text('إيميل: example@mail.com'),
                      ),
                    ],
                  ),

                  const Divider(height: 1),

                  ExpansionTile(
                    leading: const Icon(Icons.local_shipping),
                    title: const Text('تتبع طلب'),
                    children: const [
                      ListTile(
                        title: Text('أدخل رقم الطلب من الصفحة الرئيسية'),
                      ),
                    ],
                  ),

                  const Divider(height: 1),

                  ExpansionTile(
                    leading: const Icon(Icons.attach_money),
                    title: const Text('أسعار الشحن'),
                    children: const [
                      ListTile(
                        title: Text('1 كغ = 10\$'),
                      ),
                      ListTile(
                        title: Text('2 كغ = 18\$'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}