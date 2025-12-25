
import '../../../../core/class/crud.dart';
import '../../../../link_api.dart';
class VerfitycodeSignupData{
  Crud crud;
  VerfitycodeSignupData(this.crud);
  postData(String email ,String verfitycode) async{
    var respons= await crud.postData(AppLink.verfityCode, {
      "email":email,
      "verfitycode":verfitycode,
    });
    return respons.fold((l)=>l,(r)=>r );
  }
  resendData (String email  )
  async{
    var respons= await crud.postData(AppLink.resSend , {
      "email":email,
    });
    return respons.fold((l)=>l,(r)=>r );
  }
}