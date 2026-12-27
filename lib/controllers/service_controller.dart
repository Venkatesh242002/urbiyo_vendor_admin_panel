import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/instance_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:vlr/controllers/permission_controller.dart';
import 'package:permission_handler/permission_handler.dart';

import '../views/base/custom_toast.dart';

export 'package:image_picker/image_picker.dart';

class ServiceController extends GetxController implements GetxService {
  final picker = ImagePicker();

  Future<XFile?> pickImage(
    ImageSource source,
    BuildContext context,
  ) async {
    bool permission = true;

    // Browser handles its own image selection and permissions.
    if (!kIsWeb) {
      if (source == ImageSource.camera) {
        permission = await Get.find<PermissionController>()
            .getPermission(Permission.camera, context);
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        permission = await Get.find<PermissionController>()
            .getPermission(Permission.photos, context);
      }
    }

    if (!permission) {
      showCustomToast(msg: 'User Denied Permission');
      return null;
    }

    try {
      return await picker.pickImage(
        source: source,
        imageQuality: 25,
      );
    } catch (e) {
      debugPrint('Image picking error: $e');
      showCustomToast(msg: 'Unable to pick image');
      return null;
    }
  }

  Future<List<XFile>> getMultiImage() async {
    return await picker.pickMultiImage(imageQuality: 25);
  }

  Future<List<XFile>> getMultipleImages(
    BuildContext context,
  ) async {
    bool permission = true;

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      permission = await Get.find<PermissionController>()
          .getPermission(Permission.photos, context);
    }

    if (!permission) {
      showCustomToast(
        msg: 'Please allow Permission',
        toastType: ToastType.error,
      );
      return [];
    }

    try {
      return await picker.pickMultiImage(
        imageQuality: 25,
        limit: 5,
      );
    } catch (e) {
      debugPrint('Multiple image picking error: $e');
      return [];
    }
  }

  Future<String?> selectTime(BuildContext context) async {
    final TimeOfDay? timeOfDay = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      initialEntryMode: TimePickerEntryMode.dial,
    );
    if (timeOfDay == null) {
      return null;
    } else {
      return DateFormat('HH:mm')
          // ignore: use_build_context_synchronously
          .format(DateFormat("h:mm a").parse(timeOfDay.format(context)));
    }
  }
}
