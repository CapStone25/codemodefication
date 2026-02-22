import 'package:flutter/material.dart';
import 'package:shop/Screen/HomeScreen.dart';
import 'package:shop/Screen/SignUp.dart';
import 'package:shop/widget/TextFormField.dart';
import 'package:shop/widget/customButton.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Login",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Form(

            key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 80,
                backgroundColor: const Color.fromARGB(255, 220, 220, 220),
                child: Icon(Icons.shopping_cart, color: Colors.red, size: 50),
              ),
              SizedBox(height: 10),
          
              
              Customtextform(title: 'email', prefixIconn: Icon(Icons.email),ispass: false,),
              SizedBox(height: 10),
          
              Customtextform(title: "password", prefixIconn: Icon(Icons.lock),ispass: true,),



          
              SizedBox(height: 10),
              Custombutton(
                title: 'Login',
                 ontap: ()     
              {
                 if(formkey.currentState!.validate())
                 {
                Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Homescreen()));
                 }
                 },),
  //----------------------------
          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("don't have an account?"),TextButton(
                    onPressed: (){
                      Navigator.pushReplacement(context,MaterialPageRoute(builder:(context)=>Signup()));
                   }

                    , child:Text("Register",style: TextStyle(color: Colors.blue),))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}