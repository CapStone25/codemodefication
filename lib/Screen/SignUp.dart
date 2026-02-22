import 'package:flutter/material.dart';
import 'package:shop/Screen/LoginScreen.dart';
import 'package:shop/widget/TextFormField.dart';
import 'package:shop/widget/customButton.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
 final formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "SignUp",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Form(
            key:formkey ,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 80,
                  backgroundColor: const Color.fromARGB(255, 230, 229, 229),
                  child: Icon(Icons.shopping_cart, color: Colors.red, size: 50),
                ),
                SizedBox(height: 10),
                   
                    
                Customtextform(title: 'name', prefixIconn: Icon(Icons.person),ispass: false,),
                SizedBox(height: 10),
            
                Customtextform(title: 'email', prefixIconn: Icon(Icons.email),ispass: false),
                SizedBox(height: 10),
            
                Customtextform(title: "password", prefixIconn: Icon(Icons.lock),ispass: true),
            
                SizedBox(height: 10),
                
                Customtextform(title: 'phone', prefixIconn: Icon(Icons.phone),ispass: false),
                SizedBox(height: 10),
            
                Custombutton(
                  title: 'SignUp',
                   
                   ontap: () { 
                    
                  if (formkey.currentState!.validate()) {
                      Navigator.pushReplacement(
                       context, 
                      MaterialPageRoute(builder: (context)=>Loginscreen()));
                     }
                },),
                SizedBox(height: 20,),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    
                    Text("have an account"),
                    TextButton(onPressed: (){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Loginscreen()));},
                     child: Text("Login",style: TextStyle(color: Colors.blue,fontSize: 15),))
                  ],
                )
            
            
            
              ],
            ),
          ),
        ),
      ),
    );
  
  }
}