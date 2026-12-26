import 'package:dio_practice_project/core/errors/exceptions.dart';
import 'package:dio_practice_project/features/sign_in/domain/usecases/sign_in_usecase.dart';
import 'package:dio_practice_project/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignInController extends GetxController {
  final SignInUseCase signInUseCase;

  SignInController(this.signInUseCase);

  // The text the user types in the two boxes
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // true while we wait for the server (shows the spinner)
  final RxBool isLoading = false.obs;

  Future<void> signIn() async {
    isLoading.value = true;
    bool isSuccess = false;

    try {
      await signInUseCase(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      isSuccess = true;
    } on ServerException catch (e) {
      Get.snackbar('Error', e.message);
    } finally {
      isLoading.value = false;
    }

    // Navigate last: opening Home can remove this controller from memory
    if (isSuccess) {
      Get.offAllNamed(Routes.home);
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
