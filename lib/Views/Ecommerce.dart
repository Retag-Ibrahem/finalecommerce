

import 'package:ecommerce2/Customes/CardCustom.dart';
import 'package:ecommerce2/Providers/CartProvider.dart';
import 'package:ecommerce2/Providers/EcommerceProvider.dart';
import 'package:ecommerce2/Views/Cart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Ecommerce extends StatelessWidget {
  final Map<String, dynamic>? item;
  const Ecommerce({super.key, this.item});

  @override
  Widget build(BuildContext context) {
    var objpro=Provider.of<Cartprovider>(context,listen: false);
   
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Shopping",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          textAlign: TextAlign.center,
        ),
        backgroundColor: const Color.fromARGB(255, 66, 144, 142),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart()));
            },
            icon: Icon(Icons.shopping_cart, color: Colors.white),
          ),
          
        ],
        leading: IconButton(onPressed: (){}, icon: Icon (Icons.search)),
      ),
      body: Consumer<Ecommercepeovider>(
        builder: (context, value, child) {
          if (value.ecommercemodel == null) {
            value.getProductProvider();
            return CircularProgressIndicator();
          } else {
            return GridView.builder(
              itemCount: value.ecommercemodel!.data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 2,
                crossAxisSpacing: 2,
              ),
              itemBuilder: (context, index) => 
              Cardcustom(image: value.ecommercemodel!.data[index]["image"], name: value.ecommercemodel!.data[index]["name"], price: value.ecommercemodel!.data[index]["price"] ,productId:value.ecommercemodel!.data[index]["id"] ,)
              
            );
          }
        },
      ),
    );
  }
}

//    GestureDetector(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>Details(Title: value.ecommercemodel!.data[index]["name"], description: value.ecommercemodel!.data[index]["description"], image: value.ecommercemodel!.data[index]["image"], Price: value.ecommercemodel!.data[index]["price"])));},)