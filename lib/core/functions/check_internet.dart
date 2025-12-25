import 'dart:io';

checkInternet() async{

  try{
    var resuilt=await InternetAddress.lookup("google.com");

    if(resuilt.isNotEmpty && resuilt[0].rawAddress.isNotEmpty){

      return true;
    }
  }on SocketException catch(_){

    return false;
  }

}