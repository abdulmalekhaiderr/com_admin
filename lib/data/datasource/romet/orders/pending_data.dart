import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class PendingData {
  Crud crud;
  PendingData(this.crud);
  getData( ) async {
    var response = await crud.postData(AppLink.viewordespending, {});
    print("====== pendingdata ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }


  getApprove(orderid,userid,) async {
print("=================");
print("userid========= $userid");
print("orderid ========== $orderid");
print("=================");

    var response = await crud.postData(AppLink.orderapprove,{
      "uesrid":userid.toString(),
      "orderid":orderid.toString()
    });
    print("====== pendingdata ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}