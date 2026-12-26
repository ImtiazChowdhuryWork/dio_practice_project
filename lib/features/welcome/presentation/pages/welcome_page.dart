import 'package:dio_practice_project/core/styles/text_styles.dart';
import 'package:dio_practice_project/core/utils/ui_helpers.dart';
import 'package:dio_practice_project/gen/colors.gen.dart';
import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Background: brand red fading into a darker red
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.cb20000,
              Color.lerp(AppColors.cb20000, Colors.black, 0.35)!,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const Spacer(),

                // Logo badge
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.task_alt,
                    size: 64,
                    color: AppColors.cb20000,
                  ),
                ),
                UIHelper.verticalSpace(32),

                // App name and tagline
                Text(
                  'Team Task Manager',
                  textAlign: TextAlign.center,
                  style: TextFontStyle.headline24w700cFFFFFFStylePoppins,
                ),
                UIHelper.verticalSpace(12),
                Text(
                  'Plan your work, track tasks,\nand stay on top of your team.',
                  textAlign: TextAlign.center,
                  style: TextFontStyle.headline14w400cFFFFFFStylePoppins,
                ),

                const Spacer(),

                // Loading indicator at the bottom
                const SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: Colors.white,
                  ),
                ),
                UIHelper.verticalSpace(12),
                Text(
                  'Getting things ready...',
                  style: TextFontStyle.headline14w400cFFFFFFStylePoppins,
                ),
                UIHelper.verticalSpace(40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
