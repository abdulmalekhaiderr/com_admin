
import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';

class LoginData{
  Crud crud;
  LoginData(this.crud);
  postData (String email ,String passowrd, )
  async{
    var respons= await crud.postData(AppLink.loginphp , {
      "email":email,
      "password":passowrd,
    });
    return respons.fold((l)=>l,(r)=>r );
  }
}