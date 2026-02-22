
import 'package:flutter/material.dart';

class Customtextform extends StatefulWidget {
  const Customtextform({super.key, required this.title, this.prefixIconn, required this.ispass, });
  final String title;
  final Widget? prefixIconn;
  final bool ispass;
 

  @override
  State<Customtextform> createState() => _CustomtextformState();
}

class _CustomtextformState extends State<Customtextform> {
  bool isVisibale=false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText:widget.ispass? isVisibale:false,

      validator: (value){
        if(value==null||value.isEmpty){
          return "this field is required";
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: widget.title,

        suffixIcon:widget.ispass?IconButton( 
          onPressed: (){ 
          setState(() {
              isVisibale =!isVisibale; 
          });

          },
         icon: Icon(isVisibale?Icons.visibility:Icons.visibility_off)):null,

        prefixIcon: widget.prefixIconn,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}