
import 'package:ecommerce2/Model/EcommerceModel.dart';
import 'package:ecommerce2/Services/EcommercService.dart';
import 'package:flutter/foundation.dart';

class Ecommercepeovider extends ChangeNotifier {

  Ecommercemodel?ecommercemodel;
  getProductProvider()async{
    ecommercemodel=await Ecommercservice.GetProducts();
    notifyListeners();
  }
}