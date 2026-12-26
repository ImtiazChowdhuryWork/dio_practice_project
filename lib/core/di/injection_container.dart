import 'package:dio/dio.dart';
import 'package:dio_practice_project/core/network/dio_client.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';

final locator = GetIt.instance;

GetStorage get appData => locator.get<GetStorage>();

Future<void> diSetup() async {
  await _diSetupSync();
  await _diSetupAsync();
}

Future<void> _diSetupSync() async {
  // Storage
  if (!locator.isRegistered<GetStorage>()) {
    await GetStorage.init();
    locator.registerSingleton<GetStorage>(GetStorage());
  }

  // Network
  locator.registerSingleton<Dio>(DioClient.instance);
}

Future<void> _diSetupAsync() async {}
