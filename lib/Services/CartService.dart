import 'package:dio/dio.dart';
import 'package:ecommerce2/Model/CartModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
class Cartservice {
static  Dio dio=Dio();
static Future GetCart()async{
   SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");
  try {
  Response response=await dio.get("https://e-shoppingapi.runasp.net/api/Cart",
  options: Options(headers: {"Authorization": "Bearer $token"}),

  );
  return Cartmodel.fromjson(response.data);
  }on DioException catch(de){
    throw Exception(de);
  }
  catch(e){
    throw Exception(e);
  }
  
}

static Future AddCart(int productId,int quantity)async{
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");
  try {
    await dio.post("https://e-shoppingapi.runasp.net/api/Cart",
  data: {
    "productId":productId,
    "quantity":quantity,
  },
    options: Options(headers: {"Authorization": "Bearer $token"}),
  
  );

  }on DioException catch(de){
    throw Exception(de);
  }
  catch(e){
    throw Exception(e);
  }
  
}

static Future UpdateCart(int Id,int quantity)async{
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");
  try {
    await dio.put("https://e-shoppingapi.runasp.net/api/Cart/$Id",
  data: {
    
    "quantity":quantity,
  },
    options: Options(headers: {"Authorization": "Bearer $token"}),
  
  );

  }on DioException catch(de){
    throw Exception(de);
  }
  catch(e){
    throw Exception(e);
  }
}


static Future DeleteCart(int Id)async{
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");
  try {
    await dio.delete("https://e-shoppingapi.runasp.net/api/Cart/$Id",
      options: Options(headers: {"Authorization": "Bearer $token"}),
 
  );

  }on DioException catch(de){
    throw Exception(de);
  }
  catch(e){
    throw Exception(e);
  }
}
}