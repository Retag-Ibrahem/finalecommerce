
import 'package:ecommerce2/Customes/TextFailedcustom.dart';
import 'package:ecommerce2/Providers/AuthProvider.dart';
import 'package:ecommerce2/Views/Ecommerce.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  GlobalKey<FormState> Keyy = GlobalKey<FormState>();

  TextEditingController Email = TextEditingController();
  TextEditingController Password = TextEditingController();
 
  Login({super.key});

  @override
  Widget build(BuildContext context) {
    var proobj = Provider.of<Loginprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Form(
        key: Keyy,
        child: Column(
          children: [
          
            Textfeildcustom(
              labell: "Email",
              pricon: Icons.email,
              obsecure: false,
              controller: Email,
              Validate: (Email) {
                if (Email!.isEmpty) {
                  return "Must not be Empty";
                }
                if (!Email.contains('@')) {
                  return "Must Contain @";
                }
                 return null;
              },
            ),
        
            Textfeildcustom(
              labell: "Password",
              pricon: Icons.lock,
              obsecure: true,
              controller: Password,
              suficon: Icons.visibility,
              Validate: (Password) {
                if (Password!.isEmpty) {
                  return "Must not be Empty";
                }
                if (Password.length < 8) {
                  return "Must >8";
                }
                 return null;
              },
            ),
        
           
        
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () async {
                  if (Keyy.currentState!.validate()) {
                    await proobj.LoginProvider(
                      
                      Email.text,
                      Password.text,
                      
                    );
                    if (proobj.authmodel!.status == true) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: (Text(proobj.authmodel!.message))),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Ecommerce()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: (Text(proobj.authmodel!.message))),
                      );
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 31, 59, 81),
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text(
                  "login",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Create Account?"),
                SizedBox(width: 3),
                TextButton(
                  onPressed: () {
                    
                  },
                  child: Text("Signup"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}