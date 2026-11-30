import 'package:flutter/material.dart';

class Textfeildcustom extends StatelessWidget {
  final String labell;
  final IconData pricon;
  final IconData ?suficon;
  final TextEditingController controller;
  final String? Function(String?)?Validate;
  final VoidCallback? ontap;
  final bool obsecure;

  const Textfeildcustom({super.key,required this.labell,required this.pricon,this.suficon,this.ontap,required this.obsecure ,required this.controller ,this.Validate});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: TextFormField(
        controller: controller,
        obscureText: obsecure,
        validator: Validate,
      decoration: InputDecoration(
        fillColor: const Color.fromARGB(255, 221, 218, 218),
        filled: true,
        hintText: labell,
      
               prefixIcon: Icon(pricon),
               suffixIcon: Icon(suficon),
      
        border: OutlineInputBorder(borderRadius:BorderRadius.circular(10)),
        
      
      
      
      ),
      
      
      
      ),
    );
  }
}