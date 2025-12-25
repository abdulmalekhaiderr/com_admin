

import '../../../core/class/crud.dart';
import '../../../link_api.dart';

class TestData {
  Crud crud;
  TestData(this.crud);
  getData( )async {
    var response = await crud.postData(AppLink.tests, {});
    print("====== testData ${response}");
return  response.fold((l)=>l, (r)=>r);
  }
}