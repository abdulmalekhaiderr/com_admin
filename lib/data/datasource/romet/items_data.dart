import 'dart:io';
import '../../../core/class/crud.dart';
import '../../../link_api.dart';

class ItemsData {
  Crud crud;
  ItemsData(this.crud);
  get( )async {
    var response = await crud.postData(AppLink.itemsview, {});
    print("====== testData ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
  add( Map data ,File file)async {
    var response = await crud.addRequestWithImageOne(AppLink.itemsadd, data,file);
    print("====== additems ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
  edit(Map data ,File? file)async {
    var response;
    if(file==null){
       response = await crud.postData(AppLink.itemsedit, data);
      print("====== edit items ${response}");
    }else{
      response = await crud.addRequestWithImageOne(AppLink.itemsadd, data,file);
    }
    return  response.fold((l)=>l, (r)=>r);
  }

  delete(Map data )async {
    var response = await crud.postData(AppLink.itemsedelelte, data);
    print("====== items delete ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}