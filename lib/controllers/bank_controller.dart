import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class BankController extends GetxController implements GetxService {
  TextEditingController accountHolderNameController = TextEditingController();
  TextEditingController accountNameController = TextEditingController();
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController ifscCodeController = TextEditingController();

  String selectBankType = "Saving";
  List<String> bankTypeList = ["Saving", "Current"];

  void updateBankType(String gender) {
    selectBankType = gender;
    update();
  }
}
