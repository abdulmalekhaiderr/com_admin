
import 'dart:convert';
import 'dart:io';
import 'package:com_admin/core/class/StatusResquest.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

import '../functions/check_internet.dart';

class Crud {
  Future<Either<StatusResquest, Map>> postData(String linkurl, Map data) async {

      if (await checkInternet()) {
        var response = await http.post(Uri.parse(linkurl), body: data);
        if (response.statusCode == 200 || response.statusCode == 201) {
          Map responsebody = jsonDecode(response.body);
          print(responsebody) ;
          return Right(responsebody);
        } else {
          return const Left(StatusResquest.serverfailure);
        }
      }
      else {
        return const Left(StatusResquest.offlinefailure);
      }

      return const Left(StatusResquest.serverException);

  }


  Future<Either<StatusResquest, Map>> addRequestWithImageOne(
      url, data, File? image,
      [String? namerequest]) async {
    if (namerequest == null) {
      namerequest = "files";
    }

    var uri = Uri.parse(url);
    var request = http.MultipartRequest("POST", uri);
    // request.headers.addAll(_myheaders);

    if (image != null) {
      var length = await image.length();
      var stream = http.ByteStream(image.openRead());
      stream.cast();
      var multipartFile = http.MultipartFile(namerequest, stream, length,
          filename: basename(image.path));
      request.files.add(multipartFile);
    }

    // add Data to request
    data.forEach((key, value) {
      request.fields[key] = value;
    });
    // add Data to request
    // Send Request
    var myrequest = await request.send();
    // For get Response Body
    var response = await http.Response.fromStream(myrequest);
    if (response.statusCode == 200 || response.statusCode == 201) {
      print(response.body);
      Map responsebody = jsonDecode(response.body);
      return Right(responsebody);
    } else {
      return const Left(StatusResquest.serverfailure);
    }
  }

}


// import 'dart:convert';
// import 'package:dartz/dartz.dart';
// import 'package:e_commercer_shopping/core/functions/check_internet.dart';
// import 'package:http/http.dart' as http;
// import 'StatusResquest.dart';
//
// class Crud{
//   Future<Either<StatusResquest,Map>> postDat(String linkuri,Map date) async{
//    if(await checkInternet()) {
//      var response= await http.post(Uri.parse(linkuri),body: date);
//      print("============= crud $response");
//      if(response.statusCode==200 || response.statusCode==201){
//        print("=========== $response");
//        Map  responsebody=jsonDecode(response.body);
//        print("=========== crud resp $responsebody");
//        return Right(responsebody);
//      }
//      else{
//        return left(StatusResquest.serverfailure);
//      }
//    }else{
//      return left(StatusResquest.failure);
//    }
//   }
// }