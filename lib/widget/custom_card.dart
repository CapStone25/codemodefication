
import 'package:flutter/material.dart';


class CustomCard extends StatelessWidget {
  const CustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.grey
        
      ),
      

      child: Column(
        children: [
          Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQkv5sWEvwOhD_gAxRaQwSLSUFzfWRWtlNQed6Edt3rGA&s'),

           Text("Iphone",style: TextStyle(fontSize: 20),),
           Text("20000"),
    
        ],
      ),
    );
  }
}