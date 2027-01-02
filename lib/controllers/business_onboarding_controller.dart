import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:vlr/controllers/service_controller.dart';

import 'package:file_picker/file_picker.dart';

class BusinessOnBoardingController extends GetxController
    implements GetxService {
  BusinessOnBoardingController();

  bool isLoading = false;
  bool acceptTerms = true;

//   // owner profile
//   TextEditingController ownerFirstNameController = TextEditingController();
//   TextEditingController ownerMiddleNameController = TextEditingController();
//   TextEditingController ownerLastNameController = TextEditingController();
//   TextEditingController ownerDateOfBirthController = TextEditingController();
//   TextEditingController ownerEmailController = TextEditingController();
//   TextEditingController ownerMobileController = TextEditingController();

//   String? selectedGender;

//   void selectGender(String gender) {
//     selectedGender = gender;
//     update();
//   }

// // Aadhaar front and back images
//   PlatformFile? aadhaarFrontFile;
//   PlatformFile? aadhaarBackFile;

//   String? aadhaarFrontError;
//   String? aadhaarBackError;

// // Pick front image
//   Future<void> pickAadhaarFront() async {
//     await _pickAadhaarImage(isFront: true);
//   }

// // Pick back image
//   Future<void> pickAadhaarBack() async {
//     await _pickAadhaarImage(isFront: false);
//   }

// // Common image picker
//   Future<void> _pickAadhaarImage({
//     required bool isFront,
//   }) async {
//     try {
//       final result = await FilePicker.pickFiles(
//         type: FileType.custom,
//         allowedExtensions: ['jpg', 'jpeg', 'png'],
//         withData: true,
//       );

//       if (result == null || result.files.isEmpty) return;

//       final file = result.files.single;

//       if (file.size > 5 * 1024 * 1024) {
//         if (isFront) {
//           aadhaarFrontError = 'Front image must not exceed 5 MB';
//         } else {
//           aadhaarBackError = 'Back image must not exceed 5 MB';
//         }

//         update();
//         return;
//       }

//       if (isFront) {
//         aadhaarFrontFile = file;
//         aadhaarFrontError = null;
//       } else {
//         aadhaarBackFile = file;
//         aadhaarBackError = null;
//       }

//       update();
//     } catch (e) {
//       if (isFront) {
//         aadhaarFrontError = 'Unable to select front image';
//       } else {
//         aadhaarBackError = 'Unable to select back image';
//       }

//       update();
//     }
//   }

// // Remove front image
//   void removeAadhaarFront() {
//     aadhaarFrontFile = null;
//     aadhaarFrontError = null;
//     update();
//   }

// // Remove back image
//   void removeAadhaarBack() {
//     aadhaarBackFile = null;
//     aadhaarBackError = null;
//     update();
//   }

  //! store details
  TextEditingController storeBusinessNameController = TextEditingController();
  TextEditingController storeDescriptionController = TextEditingController();
  TextEditingController storeEmailController = TextEditingController();
  TextEditingController storeMobileController = TextEditingController();
  TextEditingController storeAddressController = TextEditingController();
  TextEditingController storeCityController = TextEditingController();
  TextEditingController storeStateController = TextEditingController();
  TextEditingController storePincodeController = TextEditingController();

  XFile? storeBannerImage;
  Uint8List? storeBannerImageBytes;

  XFile? storeLogoImage;
  Uint8List? storeLogoImageBytes;

  void updateImages(XFile? image) {
    storeBannerImage = image;
    update();
  }

  double? storeLatitude;
  double? storeLongitude;

  bool verificationCurrentStatusPending = false;
  bool verificationCurrentStatusRejected = false;
  bool verificationCurrentStatusSuccess = true;

  //! Store Details

  // Future<ResponseModel> generatedOtp({required String phone}) async {
  //   log('----------- generatedOtp Called ----------');
  //
  //   ResponseModel responseModel;
  //   _isLoading = true;
  //   update();
  //
  //   try {
  //     Response response = await authRepo.generateOtp(phone: phone);
  //     if ((response.data as Map).containsKey('errors')) {
  //       Fluttertoast.showToast(msg: '${response.data['message']}', toastLength: Toast.LENGTH_LONG);
  //       responseModel = ResponseModel(false, response.statusMessage ?? '', response.data['errors']);
  //     } else if (response.statusCode == 200 && response.data['success']) {
  //       responseModel = ResponseModel(true, response.statusMessage ?? '', response.data['message']);
  //       Fluttertoast.showToast(msg: '${response.data['message']}', toastLength: Toast.LENGTH_LONG);
  //     } else {
  //       responseModel = ResponseModel(false, response.statusMessage ?? '', response.data['errors']);
  //     }
  //   } catch (e) {
  //     responseModel = ResponseModel(false, "CATCH");
  //     log('++++++++++++++ ${e.toString()} +++++++++++++++++++++++++', name: "ERROR AT generatedOtp()");
  //   }
  //
  //   _isLoading = false;
  //   update();
  //   return responseModel;
  // }
  //
  // Future<ResponseModel> verifyOtp({required String phone, required String otp}) async {
  //   log('----------- verifyOtp Called ----------');
  //
  //   ResponseModel responseModel;
  //   _isLoading = true;
  //   update();
  //
  //   try {
  //     Response response = await authRepo.verifyOtp(phone: phone, otp: otp);
  //     if ((response.data as Map).containsKey('errors')) {
  //       Fluttertoast.showToast(msg: '${response.data['message']}', toastLength: Toast.LENGTH_LONG);
  //       responseModel = ResponseModel(false, response.statusMessage ?? '', response.data['errors']);
  //     } else if (response.statusCode == 200 && response.data['success']) {
  //       if (response.data['otp_verified']) {
  //         responseModel = ResponseModel(true, response.statusMessage ?? '');
  //         setUserToken(id: response.data['token']);
  //         Fluttertoast.showToast(msg: 'Otp Verified', toastLength: Toast.LENGTH_LONG);
  //       } else {
  //         responseModel = ResponseModel(true, response.statusMessage ?? '');
  //         Fluttertoast.showToast(msg: 'Incorrect Otp', toastLength: Toast.LENGTH_LONG);
  //       }
  //     } else {
  //       Fluttertoast.showToast(msg: 'Something Went Wrong', toastLength: Toast.LENGTH_LONG);
  //       responseModel = ResponseModel(false, response.statusMessage ?? '', response.data['errors']);
  //     }
  //   } catch (e) {
  //     responseModel = ResponseModel(false, "CATCH");
  //     log('++++++++++++++ ${e.toString()} +++++++++++++++++++++++++', name: "ERROR AT verifyOtp()");
  //   }
  //
  //   _isLoading = false;
  //   update();
  //   return responseModel;
  // }
  //
  // Future<ResponseModel> logoutUser() async {
  //   log('----------------- logoutUser Called ----------------');
  //
  //   ResponseModel responseModel;
  //
  //   try {
  //     Response response = await authRepo.logoutUser();
  //
  //     if (response.statusCode == 200) {
  //       if (response.data['success'] == true && response.data['message'] != null) {
  //         clearSharedData();
  //         Navigator.pushAndRemoveUntil(navigatorKey.currentContext!, getCustomRoute(child: const LoginScreen()), (route) => false);
  //         responseModel = ResponseModel(true, response.statusMessage ?? '');
  //         Fluttertoast.showToast(msg: response.data['message']);
  //       } else {
  //         responseModel = ResponseModel(false, response.statusMessage ?? '');
  //       }
  //     } else {
  //       responseModel = ResponseModel(false, response.statusMessage ?? '');
  //     }
  //   } catch (e) {
  //     responseModel = ResponseModel(false, "CATCH");
  //     log('++++++++++++++ ${e.toString()} +++++++++++++++++++++++++', name: "ERROR AT logoutUser()");
  //   }
  //
  //   return responseModel;
  // }
  //
  // Future<ResponseModel> getUserProfileData() async {
  //   log('----------- getUserProfileData Called ----------');
  //
  //   ResponseModel responseModel;
  //   _isLoading = true;
  //   update();
  //
  //   try {
  //     Response response = await authRepo.getUser();
  //     if (response.statusCode == 200) {
  //       log(response.data.toString(), name: 'ResponseDATA');
  //       if (response.data['success'] == true && response.data['data'] != null) {
  //         _userModel = UserModel.fromJson(response.data['data']);
  //         log(response.statusMessage!, name: "UserModel");
  //         authRepo.saveUserId('${_userModel!.id}');
  //         setGloabalViewStatus(status: _userModel?.isManager ?? false);
  //         responseModel = ResponseModel(true, '${response.statusMessage}');
  //       } else {
  //         responseModel = ResponseModel(false, response.statusMessage ?? '');
  //       }
  //     } else {
  //       ApiChecker.checkApi(response);
  //       responseModel = ResponseModel(false, "${response.statusMessage}");
  //     }
  //   } catch (e) {
  //     log('---- ${e.toString()} ----', name: "ERROR AT getUserProfileData()");
  //     responseModel = ResponseModel(false, "$e");
  //   }
  //
  //   _isLoading = false;
  //   update();
  //   return responseModel;
  // }

  @override
  void dispose() {
    storeBusinessNameController.dispose();
    super.dispose();
  }

  void toggleTerms() {
    acceptTerms = !acceptTerms;
    update();
  }

  @override
  void onClose() {
    // Owner profile controllers
    // ownerFirstNameController.dispose();
    // ownerMiddleNameController.dispose();
    // ownerLastNameController.dispose();
    // ownerDateOfBirthController.dispose();
    // ownerEmailController.dispose();
    // ownerMobileController.dispose();

    // Store detail controllers
    storeBusinessNameController.dispose();
    storeDescriptionController.dispose();
    storeEmailController.dispose();
    storeMobileController.dispose();
    storeAddressController.dispose();
    storeCityController.dispose();
    storeStateController.dispose();
    storePincodeController.dispose();

    // Release selected image references
    // aadhaarFrontFile = null;
    // aadhaarBackFile = null;

    storeBannerImage = null;
    storeBannerImageBytes = null;

    storeLogoImage = null;
    storeLogoImageBytes = null;

    // Clear selected location
    storeLatitude = null;
    storeLongitude = null;

    super.onClose();
  }

  // bool isLoggedIn() {
  //   return authRepo.isLoggedIn();
  // }

  // bool clearSharedData() {
  //   return authRepo.clearSharedData();
  // }

  // String getUserToken() {
  //   return authRepo.getUserToken();
  // }
}
