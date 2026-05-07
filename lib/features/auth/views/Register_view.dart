// ignore_for_file: file_names

import 'package:fhd/features/auth/controllers/auth_controller.dart';
import 'package:fhd/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text('Register'),
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: GetBuilder<AuthController>(
        builder: (controller) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: controller.registerFormKey,
                child: ListView(
                  children: [
                    const SizedBox(height: 20),
                    const Text('Create Account', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Sign up to get started', style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 30),

                    // Email
                    _buildField(
                      controller: controller.emailRegisterController,
                      label: 'Email',
                      icon: Icons.email_outlined,
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Enter your email';
                        if (!GetUtils.isEmail(v)) return 'Invalid email';
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // Username
                    _buildField(
                      controller: controller.usernameController,
                      label: 'Username',
                      icon: Icons.person_outline,
                      validator: (v) => (v == null || v.isEmpty) ? 'Enter username' : null,
                    ),

                    const SizedBox(height: 16),

                    // Password
                    _buildField(
                      controller: controller.passwordController,
                      label: 'Password',
                      icon: Icons.lock_outline,
                      obscure: controller.isRegisterPasswordHidden,
                      suffixIcon: IconButton(
                        icon: Icon(controller.isRegisterPasswordHidden ? Icons.visibility_off : Icons.visibility),
                        onPressed: () {
                          controller.isRegisterPasswordHidden = !controller.isRegisterPasswordHidden;
                          controller.update();
                        },
                      ),
                      validator: (v) => (v == null || v.length < 6) ? 'At least 6 characters' : null,
                    ),

                    const SizedBox(height: 16),

                    // Confirm Password
                    _buildField(
                      controller: controller.confirmPasswordController,
                      label: 'Confirm Password',
                      icon: Icons.lock_outline,
                      obscure: controller.isConfirmPasswordHidden,
                      suffixIcon: IconButton(
                        icon: Icon(controller.isConfirmPasswordHidden ? Icons.visibility_off : Icons.visibility),
                        onPressed: () {
                          controller.isConfirmPasswordHidden = !controller.isConfirmPasswordHidden;
                          controller.update();
                        },
                      ),
                      validator: (v) => (v == null || v.isEmpty) ? 'Confirm password' : null,
                    ),

                    const SizedBox(height: 30),

                    GestureDetector(
                      onTap: () => controller.register(),
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: const LinearGradient(colors: [Color(0xff4facfe), Color(0xff00f2fe)]),
                        ),
                        child: Center(
                          child: controller.isRegisterLoading
                              ? const CircularProgressIndicator(color: Colors.white)
                              : const Text('Register', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Already have an account? '),
                        InkWell(onTap: () => Get.offAndToNamed(Routes.login), child: const Text('Login', style: TextStyle(color: Color(0xff4facfe), fontWeight: FontWeight.bold))),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    bool obscure = false,
    Widget? suffixIcon,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      ),
    );
  }
}
