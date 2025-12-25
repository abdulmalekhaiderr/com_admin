

import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class ResetpasswordData{
  Crud crud;
  ResetpasswordData(this.crud);
  postData (String email ,String passowrd, )
  async{
    var respons= await crud.postData(AppLink.reserPassword , {
      "email":email,
      "password":passowrd,
    });
    return respons.fold((l)=>l,(r)=>r );
  }
}