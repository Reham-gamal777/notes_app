import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, this.onTap, this.isLoading = false});
 final void Function()? onTap;
 final bool isLoading ;
   
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      
      child: Container(
        
        width: MediaQuery.of(context).size.width,
        height:55 ,
          alignment: Alignment.center, 
        decoration: BoxDecoration(
          color: Color(0xFF62ffdf),
          borderRadius: BorderRadius.circular(10),
        ),
        child:isLoading?SizedBox(
          width: 24
          ,height: 24,
          child: const CircularProgressIndicator(color: Colors.black)):const Text("Add",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold))
      ),
    );
  }
}