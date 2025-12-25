

import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class VerfityCodeResetDate{
  Crud crud;
  VerfityCodeResetDate(this.crud);
  postData (String email ,String verfitycode , )
  async{
    var respons= await crud.postData(AppLink.verfityCodeResePass , {
      "email":email,
      "verfitycode":verfitycode,
    });
    return respons.fold((l)=>l,(r)=>r );
  }

}