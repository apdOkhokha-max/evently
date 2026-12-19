import 'package:evently/core/color/App_colors.dart';
import 'package:flutter/material.dart';

class DialogUtil {
  static void showloading({required BuildContext context,required String loading}){
    showDialog(context: context,
        barrierDismissible: false,
        builder:(context) =>AlertDialog(
            content: Row(
              spacing: 10,
              children: [
                CircularProgressIndicator(color: AppColors.LightBlue,),
                Text(loading,style:TextStyle(
                  color: AppColors.DarkBlue,
                   fontWeight: FontWeight.w600,
                  fontSize: 16
                ),)

              ],
            )) );

}
static void hideloding({required BuildContext context}){
    Navigator.pop(context);
}
static void showMessage({required BuildContext context,
required String message,String title='',String?posActionName,VoidCallback?onPosActoin,
String?negActionName,VoidCallback?onNegActoin}){
    List<Widget>actions=[];
    if(posActionName!=null){
      actions.add(
        TextButton(onPressed: (){
          Navigator.pop(context);
          onPosActoin?.call();
        }, child: Text(posActionName,style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Colors.blue,
        ),))
      );
    }
    if(negActionName!=null){
      actions.add(
          TextButton(onPressed: (){
            Navigator.pop(context);
            onNegActoin?.call();
          }, child: Text(negActionName,style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500
          ),))
      );
    }

   showDialog(context: context,
       builder: (context) => AlertDialog(
         content: Text(message, style: TextStyle(
           fontSize: 14,
           fontWeight: FontWeight.w400
         ),),
         title:Text(title,style: TextStyle(
           fontWeight: FontWeight.w400,
             fontSize: 13
         ),),
         actions: actions,
       ));
}

}