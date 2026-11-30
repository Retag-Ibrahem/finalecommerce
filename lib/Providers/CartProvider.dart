import 'package:ecommerce2/Model/CartModel.dart';
import 'package:ecommerce2/Services/CartService.dart';
import 'package:flutter/material.dart';

class Cartprovider extends ChangeNotifier {

  Cartmodel?cartmodel;
  GetCartProvider()async{
    cartmodel=await Cartservice.GetCart();
    notifyListeners();
  }

   AddCartProvider(int productId,int quantity)async{
    await Cartservice.AddCart( productId, quantity);
    await GetCartProvider();
  }

   UpdateCartProvider(int productId,int quantity)async{
    await Cartservice.UpdateCart( productId, quantity);
    await GetCartProvider();
  }

   DeleteCartProvider(int productId)async{
    await Cartservice.DeleteCart( productId);
    await GetCartProvider();
  }

  




}