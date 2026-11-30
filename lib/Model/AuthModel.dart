class Authmodel {
Map<String,dynamic>?data;
  bool status;
  String message;
  Authmodel({required this.status,required this.message,required this.data});
  factory Authmodel.fromjson(Map<String ,dynamic>json){
    return Authmodel(status: json["status"], message: json["message"],data: json["data"]);

  }
}