import 'package:get/get.dart';

validInput({String? val, int? min, int? max, String? type}) {
  if (type == "username") {
    if (!GetUtils.isUsername(val!)) {
      return " not val!id username";
    }
  }
  if (type == "email") {
    if (!GetUtils.isEmail(val!)) {
      return " not val!id email";
    }
  }
  if (type == "phone") {
    if (!GetUtils.isPhoneNumber(val!)) {
      return " not val!id phone";
    }
  }

  if(val!.isEmpty){
    return "is Empty  val!ue";
  }
  if (val.length < min!) {
    return "value can not less  than2  $min ";
  }
  if (val.length > max!) {
    return "value can not larger  than  11  $max ";
  }
}
