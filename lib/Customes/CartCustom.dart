import 'package:ecommerce2/Providers/CartProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class Cartcustom extends StatelessWidget {
 final String image;
 final String name;
 final num price;
 final int quantity;
 final int id;
  const Cartcustom({super.key,required this.image,required this.name,required this.price,required this.quantity,required this.id});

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
                leading: Image.network(image,height: 100,width: 100,),
                title: Text(name),
                subtitle: Text("${price}"),
                trailing: 
                Container(
                   height: 200,
                 width: 200 ,
                  child: Row(children: [
                    Text("${quantity}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                    IconButton(onPressed: ()async{
                     await objpro.DeleteCartProvider(id);
                      
                    }, icon: Icon(Icons.delete)),

                     IconButton(onPressed: ()async{
                     await objpro.UpdateCartProvider(id,quantity+1);
                      
                    }, icon: Icon(Icons.add)),

                     IconButton(onPressed: ()async{
                      if(quantity>1){
                     await objpro.UpdateCartProvider(id,quantity-1);
                      }
                      
                    }, icon: Icon(Icons.remove)),

                  ],),
              
                )
              
              ),
            ),
  
          ],
        ),
      ),
    );
  }
}