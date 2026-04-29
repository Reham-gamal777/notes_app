import 'package:flutter/material.dart';
import 'package:notes_app/views/widgets/custom_icon.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.title, required this.icon, this.onPressed});
  final  IconData icon;
  final String title;
  final void Function()? onPressed;
 
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
                children: [
                  Text(title,style: TextStyle(fontSize:30,fontWeight: FontWeight.bold,color: Colors.white),),
                  Spacer(),
                  Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(  0.05),
                      borderRadius: BorderRadius.circular(10),),
              
          
                       child: CustomIcon(icon: icon,
                       onPressed: onPressed,),
                    ),
                   
                  
                ],
              ),
    );
  }
}