

import '../../../core/class/crud.dart';
import '../../../link_api.dart';

class NotificationData {
  Crud crud;
  NotificationData(this.crud);
  getData(id)async {
    var response = await crud.postData(AppLink.notification, {"id":id});
    print("====== not ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}