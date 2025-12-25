import 'dart:io';
import '../../../core/class/crud.dart';
import '../../../link_api.dart';

class CategoriesData {
  Crud crud;
  CategoriesData(this.crud);
  get( )async {
    var response = await crud.postData(AppLink.categoriesview, {});
    print("====== testData ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
  add( Map data ,File file)async {
    var response = await crud.addRequestWithImageOne(AppLink.categoriesadd, data,file);
    print("====== testData ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
  edit(Map data ,File? file)async {
    var response;
    if(file==null){
       response = await crud.postData(AppLink.categoriesedit, data);
      print("====== testData ${response}");
    }else{
      response = await crud.addRequestWithImageOne(AppLink.categoriesadd, data,file);
    }
    return  response.fold((l)=>l, (r)=>r);
  }

  delete(Map data )async {
    var response = await crud.postData(AppLink.categoriesdelete, data);
    print("====== testData ${response}");
    return  response.fold((l)=>l, (r)=>r);
  }
}