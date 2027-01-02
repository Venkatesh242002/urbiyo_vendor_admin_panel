import 'dart:developer';
import 'package:get/get_connect.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:vlr/services/extensions.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/constants.dart';
import '../api/api_client.dart';

class AuthRepo {
  final SharedPreferences sharedPreferences;
  final ApiClient apiClient;
  AuthRepo({required this.sharedPreferences, required this.apiClient});

  Future<Response> register({required FormData data}) async =>
      await apiClient.postData(
        AppConstants.register,
        "register",
        data,
      );

  Future<Response> login({required FormData data}) async =>
      await apiClient.postData(
        AppConstants.login,
        "login",
        data,
      );
  Future<Response> fetchProfile() async => await apiClient.getData(
        AppConstants.login,
        "fetchProfile",
      );

  String getUserToken() {
    return sharedPreferences.getString(AppConstants.token) ?? "";
  }

  Future<bool> saveUserToken(String token) async {
    apiClient.token = token;
    apiClient.updateHeader(token);
    log("token is save ${apiClient.token}");
    return await sharedPreferences.setString(AppConstants.token, token);
  }

  String getUserId() {
    return sharedPreferences.getString(AppConstants.userId) ?? "";
  }

  bool isLoggedIn() {
    return sharedPreferences.containsKey(AppConstants.token);
  }

  bool clearSharedData() {
    sharedPreferences.remove(AppConstants.token);
    sharedPreferences.remove(AppConstants.userId);
    apiClient.token = '';
    apiClient.updateHeader('');
    return true;
  }

  Future<String> getDeviceId() async {
    int count = 0;

    while (OneSignal.User.pushSubscription.id.isNotValid && count < 0) {
      await Future.delayed(const Duration(seconds: 1));
      count++;

      log(count.toString(), name: 'DeviceId Wait Count');
      log('${OneSignal.User.pushSubscription.id}', name: "12345678");
      log('${OneSignal.User.pushSubscription.token}', name: "12345678");
    }

    if (OneSignal.User.pushSubscription.id.isValid) {
      return OneSignal.User.pushSubscription.id!;
    } else {
      return '12345678';
    }
  }
}
