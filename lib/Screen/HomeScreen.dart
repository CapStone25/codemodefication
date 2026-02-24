import 'package:flutter/material.dart';
import 'package:shop/widget/custom_card.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Shop App",style: TextStyle(color: Colors.purple,fontSize: 30,fontWeight: FontWeight.bold),),),

      body: GridView.builder(
        itemCount: 7,
        gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing:12,mainAxisSpacing: 12) ,
         itemBuilder: (context,index)
      {
          return CustomCard();   
      }
      
    
      
      )
    

    );
  }
}



