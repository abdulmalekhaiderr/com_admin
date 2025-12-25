

import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class OrderDatailsData {
  Crud crud;
  OrderDatailsData(this.crud);
  getData( id )async {
    var response = await crud.postData(AppLink.vieworderarchive, {
      "id":id
    });
    print("====== OrderDataulsData ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}