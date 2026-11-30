class Cartmodel {
  final String message;
  final bool status;
  final List<dynamic>data;


  Cartmodel({required this.status,required this.message, required this.data,});
  factory Cartmodel.fromjson(Map<String,dynamic>json)
  {
   return Cartmodel(status: json["status"], message: json["message"], data: json["data"]) ;
  }
}