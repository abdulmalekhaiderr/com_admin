

import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class AcceptData {
  Crud crud;
  AcceptData(this.crud);
  getData( )async {
    var response = await crud.postData(AppLink.vieworderaraccepted, {
    });
    print("====== acceptdata ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
  donprepare( orderid,userid,ordertype)async {
    var response = await crud.postData(AppLink.orderprepare, {
      "orderid":orderid.toString(),
      "uesrid":userid.toString(),
      "ordertype":ordertype.toString()


    });
    print("====== acceptdata ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}