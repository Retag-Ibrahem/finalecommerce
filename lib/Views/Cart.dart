

import 'package:ecommerce2/Customes/CardCustom.dart';
import 'package:ecommerce2/Customes/CartCustom.dart';
import 'package:ecommerce2/Providers/CartProvider.dart';
import 'package:ecommerce2/Providers/EcommerceProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Cart extends StatelessWidget {
  
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cart",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          textAlign: TextAlign.center,
        ),
        backgroundColor: const Color.fromARGB(255, 66, 144, 142),
       
       
      ),
      body: Consumer<Cartprovider>(
        builder: (context, value, child) {
          if (value.cartmodel == null) {
            value.GetCartProvider();
            return CircularProgressIndicator();
          } else {
            return ListView.builder(itemCount:value.cartmodel!.data.length ,itemBuilder:(context, index) => 
            Cartcustom(image: value.cartmodel!.data[index]["image"], name: value.cartmodel!.data[index]["productName"], price: value.cartmodel!.data[index]["price"], quantity: value.cartmodel!.data[index]["quantity"],id: value.cartmodel!.data[index]["id"],)
            
            ,);
          }
        },
      ),
    );
  }
}

//    GestureDetector(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>Details(Title: value.ecommercemodel!.data[index]["name"], description: value.ecommercemodel!.data[index]["description"], image: value.ecommercemodel!.data[index]["image"], Price: value.ecommercemodel!.data[index]["price"])));},)