import 'package:ecommerce2/Providers/CartProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Cardcustom extends StatelessWidget {
 final String image;
 final String name;
 final num price;
 final int productId;


  const new({super.key,required this.image,required this.name,required this.price,required this.productId});

  @override
  Widget build(BuildContext context) {
    var objpro=Provider.of<Cartprovider>(context,listen: false);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 8,
        color: Colors.white,
        shadowColor: Colors.black,
        child: Column(
          children: [
            Center(
              child: ListTile(
                leading: Image.network(image),
                title: Text(name),
                subtitle: Text("${price}"),
              
              ),
            ),
        ElevatedButton( onPressed: (){objpro.AddCartProvider(productId, 1);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(objpro.cartmodel!.message)));

        },
           child: Text("Add To Cart"))
          ],
        ),
      ),
    );
  }
}