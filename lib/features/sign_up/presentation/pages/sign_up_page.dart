import 'package:dio_practice_project/core/styles/text_styles.dart';
import 'package:dio_practice_project/core/utils/ui_helpers.dart';
import 'package:dio_practice_project/gen/colors.gen.dart';
import 'package:dio_practice_project/shared/widgets/custom_elevated_button.dart';
import 'package:dio_practice_project/shared/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and subtitle
              Text(
                'Create account',
                style: TextFontStyle.headline28w500c000000StylePoppins,
              ),
              UIHelper.verticalSpace(8),
              Text(
                'Sign up to start managing your tasks',
                style: TextFontStyle.headline14w400c999999StylePoppins,
              ),
              UIHelper.verticalSpace(32),

              // Fields
              const CustomTextFormField(
                labelText: 'Full name',
                prefixIcon: Icons.person_outline,
              ),
              UIHelper.verticalSpace(16),
              const CustomTextFormField(
                labelText: 'Email',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              UIHelper.verticalSpace(16),
              const CustomTextFormField(
                labelText: 'Password',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),
              UIHelper.verticalSpace(32),

              // Main button
              CustomElevatedButton(
                buttonTitle: 'Create Account',
                buttonHeight: 56,
                buttonWidth: double.infinity,
                buttonColor: AppColors.cb20000,
                onTap: () {},
              ),
              UIHelper.verticalSpace(24),

              // Footer link: go back to Sign In
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Already have an account?',
                      style: TextFontStyle.headline14w400c999999StylePoppins,
                    ),
                    TextButton(
                      onPressed: () => Get.back(),
                      child: Text(
                        'Sign in',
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
