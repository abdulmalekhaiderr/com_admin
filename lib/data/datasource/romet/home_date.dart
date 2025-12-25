import '../../../core/class/crud.dart';
import '../../../link_api.dart';


class HomeDate {
  Crud crud;
  HomeDate(this.crud);
  getData() async
  {
    var response = await crud.postData(AppLink.homePage, {});
    print("====== testData ${response}");
    return  response.fold((l)=>l, (r)=>r);

  }
  searchitems(String itemsName
      ) async
  {
    var response = await crud.postData(AppLink.itemsSearch, {
      "search":itemsName
    });
    print("====== testData ${response}");
    return  response.fold((l)=>l, (r)=>r);

  }
}