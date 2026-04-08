import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            bottom: -120,
            left: -90,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF4656B8).withValues(alpha: 0.08),
              ),
            ),
          ),
          SafeArea(
            child: Row(
              children: [
                if (MediaQuery.sizeOf(context).width >= 900)
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(56),
                      color: const Color(0xFFF5F2FB),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'The Editorial Inquirer',
                            style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF4656B8)),
                          ),
                          const Spacer(),
                          Text(
                            'Craft your personal narrative.',
                            style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontSize: 56),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Join a community of thoughtful contributors sharing insights.',
                            style: TextStyle(color: Color(0xFF5E5E68), fontSize: 16),
                          ),
                          const Spacer(),
                        ],
                      ),
                    ),
                  ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Begin your journey', style: Theme.of(context).textTheme.headlineSmall),
                          const SizedBox(height: 8),
                          const Text(
                            'Step into a space of intentional curiosity.',
                            style: TextStyle(color: Color(0xFF5E5E68)),
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'MOBILE NUMBER',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2, color: Color(0xFF5E5E68)),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: controller.phoneController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            decoration: const InputDecoration(
                              hintText: 'Enter 10-digit mobile',
                              prefixIcon: Icon(Icons.phone_outlined),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'PASSWORD',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2, color: Color(0xFF5E5E68)),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: controller.passwordController,
                            obscureText: true,
                            decoration: const InputDecoration(
                              hintText: 'Enter password',
                              prefixIcon: Icon(Icons.lock_outline),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'CONFIRM PASSWORD',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2, color: Color(0xFF5E5E68)),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: controller.confirmPasswordController,
                            obscureText: true,
                            decoration: const InputDecoration(
                              hintText: 'Re-enter password',
                              prefixIcon: Icon(Icons.lock_person_outlined),
                            ),
                          ),
                          const SizedBox(height: 26),
                          Obx(
                            () => SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: controller.isLoading.value ? null : controller.register,
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                                ),
                                child: controller.isLoading.value
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      )
                                    : const Text('Sign Up'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
