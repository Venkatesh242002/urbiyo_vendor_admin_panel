import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:get/get_connect/http/src/multipart/form_data.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:material_ui/material_ui.dart';

import 'package:vlr/data/models/response/response_model.dart';
import 'package:vlr/data/models/user_model.dart';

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

      final Response response = await authRepo.login(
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
  //* fetch profile
  // --------------------------------------------------

  String? selectedGender;
  String? profileImageUrl;
  final TextEditingController dateOfBirthController = TextEditingController();

  void selectGender(String gender) {
    selectedGender = gender;
    update();
  }

// Aadhaar front and back images
  PlatformFile? aadhaarFrontFile;
  PlatformFile? aadhaarBackFile;

  String? aadhaarFrontError;
  String? aadhaarBackError;

// Pick front image
  Future<void> pickAadhaarFront() async {
    await _pickAadhaarImage(isFront: true);
  }

// Pick back image
  Future<void> pickAadhaarBack() async {
    await _pickAadhaarImage(isFront: false);
  }

// Common image picker
  Future<void> _pickAadhaarImage({
    required bool isFront,
  }) async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
        withData: true,
      );

      if (result == null || result.files.isEmpty) return;

      final file = result.files.single;

      if (file.size > 5 * 1024 * 1024) {
        if (isFront) {
          aadhaarFrontError = 'Front image must not exceed 5 MB';
        } else {
          aadhaarBackError = 'Back image must not exceed 5 MB';
        }

        update();
        return;
      }

      if (isFront) {
        aadhaarFrontFile = file;
        aadhaarFrontError = null;
      } else {
        aadhaarBackFile = file;
        aadhaarBackError = null;
      }

      update();
    } catch (e) {
      if (isFront) {
        aadhaarFrontError = 'Unable to select front image';
      } else {
        aadhaarBackError = 'Unable to select back image';
      }

      update();
    }
  }

// Remove front image
  void removeAadhaarFront() {
    aadhaarFrontFile = null;
    aadhaarFrontError = null;
    update();
  }

// Remove back image
  void removeAadhaarBack() {
    aadhaarBackFile = null;
    aadhaarBackError = null;
    update();
  }

  UserModel? userModel;
  Future<ResponseModel> fetchProfile() async {
    log('----------- fetchProfile Called ----------');

    isLoading = true;
    update();

    try {
      final Response response = await authRepo.fetchProfile();

      final body = response.body['data'];

      if (body['status'] == true) {
        userModel = UserModel.fromJson(body);
        fillDataProfileTestController(userModel);
        return ResponseModel(
          true,
          body['message']?.toString() ?? "fetchProfile successful",
        );
      }

      final message = body is Map
          ? body['message']?.toString() ?? "Error while fetchProfile user"
          : "Invalid server response";

      return ResponseModel(false, message);
    } catch (e, stackTrace) {
      log(
        'ERROR AT fetchProfile(): $e',
        error: e,
        stackTrace: stackTrace,
      );

      return ResponseModel(
        false,
        "Error while fetchProfile user",
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  // --------------------------------------------------
  // FILL PROFILE CONTROLLERS
  // --------------------------------------------------

  void fillDataProfileTestController(UserModel? user) {
    if (user == null) return;

    firstNameController.text = user.firstName ?? "";
    lastNameController.text = user.lastName ?? "";
    emailController.text = user.email ?? "";
    mobileController.text = user.mobile ?? "";
    selectedGender = user.gender?.toString() ?? "";
    dateOfBirthController.text = user.dateOfBirth?.toString() ?? "";
    profileImageUrl = user.profileImageUrl?.toString();

    update();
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
