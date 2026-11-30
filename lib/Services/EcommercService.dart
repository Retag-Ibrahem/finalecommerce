import 'package:dio/dio.dart';
import 'package:ecommerce2/Model/EcommerceModel.dart';

class Ecommercservice {

static  Dio dio=Dio();
static Future<Ecommercemodel>GetProducts()async{
  try{
  Response response=await dio.get("https://e-shoppingapi.runasp.net/api/products");
  return Ecommercemodel.fromjson(response.data);

}on DioException catch(de){
  throw Exception(de);
}
catch(e){
  throw Exception(e);
}
}
}
