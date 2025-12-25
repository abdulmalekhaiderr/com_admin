
import '../class/StatusResquest.dart';

handlingData(respons){
  if(respons is StatusResquest){
    print("handle ======== $respons ");
    return respons;
  }else{
    return StatusResquest.success;
  }


}