import 'dart:developer';

import 'package:get/get_connect/http/src/multipart/form_data.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:material_ui/material_ui.dart';

import 'package:vlr/data/models/response/response_model.dart';

import '../data/repositories/auth_repo.dart';

class AuthController extends GetxController implements GetxService {
  final AuthRepo authRepo;

  AuthController({required this.authRepo});

  bool isLoading = false;

  // Registration agreement
  bool termsAgreed = false;
  bool privacyAgreed = false;

  // Text controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final TextEditingController businessNameController = TextEditingController();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController middleNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();

  final TextEditingController mobileController = TextEditingController();
  final TextEditingController optController = TextEditingController();

  // --------------------------------------------------
  // TERMS & PRIVACY AGREEMENT
  // --------------------------------------------------

  void updateTermsAgreed({required bool? value}) {
    termsAgreed = value ?? false;
    update();
  }

  void updatePrivacyAgreed({required bool? value}) {
    privacyAgreed = value ?? false;
    update();
  }

  bool get hasAcceptedAgreements => termsAgreed && privacyAgreed;

  void resetAgreements() {
    termsAgreed = false;
    privacyAgreed = false;
    update();
  }

  // --------------------------------------------------
  // REGISTER USER
  // --------------------------------------------------

  Future<ResponseModel> registerUser() async {
    log('----------- registerUser Called ----------');

    isLoading = true;

    // Both agreements are mandatory.
    if (!termsAgreed || !privacyAgreed) {
      return ResponseModel(
        false,
        "Please accept Terms & Conditions and Privacy Policy",
      );
    }

    isLoading = true;
    update();

    try {
      final Map<String, dynamic> data = {
        "business_name": businessNameController.text.trim(),
        "email": emailController.text.trim(),
        "password": passwordController.text.trim(),
        "confirmPassword": confirmPasswordController.text.trim(),
        "terms_agreed": termsAgreed,
        "privacy_agreed": privacyAgreed,
      };

      log("Registration Request: $data");

      final Response response = await authRepo.register(
        data: FormData(data),
      );

      log("Registration Response: ${response.body}");

      final body = response.body;

      if (body['status'] == true) {
        final token = (body['data'] is Map ? body['data']['jwt'] : null);

        if (token != null && token.toString().isNotEmpty) {
          authRepo.saveUserToken(token.toString());
        }

        // Clear registration data after success.
        clearRegistrationFields();

        return ResponseModel(
          true,
          body['message']?.toString() ?? "Login successful",
        );
      }

      final message = body is Map
          ? body['message']?.toString() ?? "Error while Login user"
          : "Invalid server response";

      return ResponseModel(false, message);
    } catch (e, stackTrace) {
      log(
        'ERROR AT registerUser(): $e',
        error: e,
        stackTrace: stackTrace,
      );

      return ResponseModel(
        false,
        "Error while registering user",
      );
    } finally {
      isLoading = false;
      update();
    }
  }
  // --------------------------------------------------
  // LOGIN USER
  // --------------------------------------------------

  Future<ResponseModel> loginUser() async {
    log('----------- loginUser Called ----------');

    isLoading = true;
    update();

    try {
      final Map<String, dynamic> data = {
        "email": emailController.text.trim(),
        "password": passwordController.text.trim(),
      };

      log("loginUser Request: $data");

      final Response response = await authRepo.register(
        data: FormData(data),
      );

      final body = response.body;

      if (body['status'] == true) {
        final token = (body['data'] is Map ? body['data']['jwt'] : null);

        if (token != null && token.toString().isNotEmpty) {
          authRepo.saveUserToken(token.toString());
        }

        // Clear registration data after success.
        clearRegistrationFields();

        return ResponseModel(
          true,
          body['message']?.toString() ?? "Registration successful",
        );
      }

      final message = body is Map
          ? body['message']?.toString() ?? "Error while registering user"
          : "Invalid server response";

      return ResponseModel(false, message);
    } catch (e, stackTrace) {
      log(
        'ERROR AT registerUser(): $e',
        error: e,
        stackTrace: stackTrace,
      );

      return ResponseModel(
        false,
        "Error while registering user",
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  // --------------------------------------------------
  // CLEAR REGISTRATION FIELDS
  // --------------------------------------------------

  void clearRegistrationFields() {
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();

    businessNameController.clear();

    firstNameController.clear();
    middleNameController.clear();
    lastNameController.clear();

    mobileController.clear();
    optController.clear();

    termsAgreed = false;
    privacyAgreed = false;
  }

  // --------------------------------------------------
  // AUTH METHODS
  // --------------------------------------------------

  bool isLoggedIn() {
    return authRepo.isLoggedIn();
  }

  bool clearSharedData() {
    return authRepo.clearSharedData();
  }

  String getUserToken() {
    return authRepo.getUserToken();
  }

  // --------------------------------------------------
  // DISPOSE
  // --------------------------------------------------

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    businessNameController.dispose();

    firstNameController.dispose();
    middleNameController.dispose();
    lastNameController.dispose();

    mobileController.dispose();
    optController.dispose();

    super.dispose();
  }
}
