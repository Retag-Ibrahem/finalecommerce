class Ecommercemodel  {
  List<dynamic>data;

  Ecommercemodel({required this.data});
  factory Ecommercemodel.fromjson(Map<String,dynamic>json){
    return Ecommercemodel(data: json["data"]);
  }
}  