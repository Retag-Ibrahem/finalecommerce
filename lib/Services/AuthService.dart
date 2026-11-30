import 'package:dio/dio.dart';

import 'package:ecommerce2/Model/AuthModel.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Authservices {
  static Dio dio=Dio();
  static Future<Authmodel>SignUpReq(String Name,String Email,String Password,String Phone)async{
    try{
    Response response=await dio.post("https://e-shoppingapi.runasp.net/api/auth/register",
    data: {
      "Name":Name,
      "Email":Email,
      "Password":Password,
      "Phone":Phone,
    }
    
    );
    return Authmodel.fromjson(response.data);

  }on DioException catch(de){
    throw Exception(de);
  }
  catch(e){
    throw Exception(e);
  }

  }

    static Future<Authmodel>LoginReq(String Email,String Password)async{
    try{
    Response response=await dio.post("https://e-shoppingapi.runasp.net/api/auth/login",
    data: {
     
      "Email":Email,
      "Password":Password,
      
    }

    );
    Authmodel authmodel=Authmodel.fromjson(response.data);
    SharedPreferences Pref=await SharedPreferences.getInstance();
    if(authmodel.status==true){
    await Pref.setString("token", authmodel.data!["token"]);
    print(response.data["data"]["token"]);
    }
    
    return Authmodel.fromjson(response.data);

  }on DioException catch(de){
    throw Exception(de);
  }
  catch(e){
    throw Exception(e);
  }
    }

}