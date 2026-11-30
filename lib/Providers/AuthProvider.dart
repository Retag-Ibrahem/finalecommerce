
import 'package:ecommerce2/Model/AuthModel.dart';
import 'package:ecommerce2/Services/AuthService.dart';
import 'package:flutter/material.dart';

class SignUpprovider extends ChangeNotifier{

  Authmodel?authmodel;
  Future<void> SignUpProvider(String Name,String Email,String Password,String Phone)async{
    authmodel=await Authservices.SignUpReq(Name, Email, Password, Phone);
  }


}

class Loginprovider extends ChangeNotifier {
   Authmodel?authmodel;
  
Future<void> LoginProvider(String Email,String Password)async{
  authmodel=await Authservices.LoginReq(Email, Password);
}

}