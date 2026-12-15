import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';
import 'package:order_management/features/login/login.controller.dart';
import 'package:order_management/widgets/custom-form-field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
                left: 16, right: 16, top: 200, bottom: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Order Management',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                GetBuilder<LoginController>(
                  init: LoginController(),
                  builder: (controller) {
                    return Column(
                      children: [
                        CustomTextField(
                          controller: controller.emailController,
                          textInputType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          hintText: 'Enter your email address',
                          prefixIcon: Icons.email_outlined,
                          outlineBorderRadius: 12,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your email';
                            }

                            if (!GetUtils.isEmail(value.trim())) {
                              return 'Please enter a valid email address';
                            }

                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          controller: controller.passwordController,
                          textInputType: TextInputType.visiblePassword,
                          textInputAction: TextInputAction.done,
                          hintText: 'Enter your password',
                          prefixIcon: Icons.lock_outlined,
                          outlineBorderRadius: 12,
                        ),
                        Row(
                          children: [
                            Obx(
                              () => Checkbox(
                                value: controller.rememberPassword.value,
                                onChanged: (value) {
                                  controller.rememberPassword.value = value!;
                                },
                              ),
                            ),
                            const Text(
                              'Remember Me',
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : () async {
                                  await controller.login(
                                    email: controller.emailController.text,
                                    password:
                                        controller.passwordController.text,
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                Image.asset(
                  'lib/core/assets/logo.gif',
                  fit: BoxFit.fill,
                  width: 20,
                  height: 250,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
