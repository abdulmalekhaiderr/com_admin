import '../../../core/class/crud.dart';
import '../../../link_api.dart';

class CheckoutData {
  Crud crud;
  CheckoutData(this.crud);
  checkout( Map data)async {
    var response = await crud.postData(AppLink.checkout, data);
    print("====== checkout  ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}