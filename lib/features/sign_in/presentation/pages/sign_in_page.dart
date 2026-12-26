import 'package:dio_practice_project/core/styles/text_styles.dart';
import 'package:dio_practice_project/core/utils/ui_helpers.dart';
import 'package:dio_practice_project/features/sign_in/presentation/controllers/sign_in_controller.dart';
import 'package:dio_practice_project/gen/colors.gen.dart';
import 'package:dio_practice_project/routes/routes.dart';
import 'package:dio_practice_project/shared/widgets/custom_elevated_button.dart';
import 'package:dio_practice_project/shared/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ask GetX for the controller that the binding built
    final controller = Get.find<SignInController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(40),

              // Logo badge
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.cb20000.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.task_alt, size: 36, color: AppColors.cb20000),
                ),
              ),
              UIHelper.verticalSpace(24),

              // Title and subtitle
              Text(
                'Welcome back',
                style: TextFontStyle.headline28w500c000000StylePoppins,
              ),
              UIHelper.verticalSpace(8),
              Text(
                'Sign in to continue to your tasks',
                style: TextFontStyle.headline14w400c999999StylePoppins,
              ),
              UIHelper.verticalSpace(32),

              // Fields: the controller holds the text the user types
              CustomTextFormField(
                labelText: 'Email',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                controller: controller.emailController,
              ),
              UIHelper.verticalSpace(16),
              CustomTextFormField(
                labelText: 'Password',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
                controller: controller.passwordController,
              ),

              // Forgot password link
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Forgot password?',
                    style: TextFontStyle.headline14w400cb20000StylePoppins,
                  ),
                ),
              ),
              UIHelper.verticalSpace(16),

              // Main button: shows the spinner while the controller is busy
              Obx(
                () => CustomElevatedButton(
                  buttonTitle: 'Sign In',
                  buttonHeight: 56,
                  buttonWidth: double.infinity,
                  buttonColor: AppColors.cb20000,
                  isLoading: controller.isLoading.value,
                  isDisabled: controller.isLoading.value,
                  onTap: () => controller.signIn(),
                ),
              ),
              UIHelper.verticalSpace(24),

              // Footer link
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextFontStyle.headline14w400c999999StylePoppins,
                    ),
                    TextButton(
                      onPressed: () => Get.toNamed(Routes.signUp),
                      child: Text(
                        'Sign up',
                        style: TextFontStyle.headline16w500cb20000StylePoppins,
                      ),
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpace(24),
            ],
          ),
        ),
      ),
    );
  }
}
