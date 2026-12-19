import 'package:flutter/material.dart';
typedef OnChanged = void Function(String)? ;
typedef OnValidator = String ?  Function(String?)? ;
class CustomText extends StatelessWidget {
  final double radius;
  final Color? borderColor;
  final bool? filled;
  final Color? fillColor;
  final String? hintText;
  final String? labelText;
  final TextStyle? hintstyle;
  final TextStyle? labelstyle;
  final TextStyle? style;
  final TextEditingController? controller;
  final OnChanged onChanged;
  final bool obsceretext ;
  final TextInputType? keyboardtype ;
  final String?  obscuringCharacter ;
  final OnValidator Validator ;
  final Widget?suffixIcon ;
  final Widget?  prefixIcon ;
  final int? maxLines;
  final TextAlignVertical? textAlignVertical;


  const CustomText({super.key,this.radius=16,this.borderColor,
    this.filled,this.fillColor,this.onChanged,this.controller,
    this.hintText,this.hintstyle,this.keyboardtype,this.labelstyle
    ,this.labelText,this.obsceretext=false,this.obscuringCharacter,
    this.style,this.Validator,this.prefixIcon,this.suffixIcon,
    this.maxLines, this.textAlignVertical,
  });

  @override
  Widget build(BuildContext context) {

    return TextFormField(
       style: style,
      decoration:
      InputDecoration(
        enabledBorder:_bulitDecorationItem(borderSideColor: Theme.of(context).dividerColor),
        focusedBorder: _bulitDecorationItem(borderSideColor: Theme.of(context).dividerColor),
        errorBorder: _bulitDecorationItem(borderSideColor:Colors.red),
        focusedErrorBorder:_bulitDecorationItem(borderSideColor:Colors.red),
        filled: filled,
        fillColor: fillColor,
        hintText:hintText ,
        labelText:labelText,
        hintStyle:hintstyle ,
        labelStyle: labelstyle,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,


      ),
        controller: controller,
     onChanged:onChanged ,
      obscureText:obsceretext ,
      keyboardType: keyboardtype,
      obscuringCharacter: obscuringCharacter??'*',
      validator: Validator,
      maxLines: maxLines ?? 1,
      textAlignVertical: textAlignVertical ?? TextAlignVertical.center,

    );
  }

  OutlineInputBorder _bulitDecorationItem({required Color borderSideColor}){
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: BorderSide(
            width: 2,
            color:borderColor?? borderSideColor

        )
    );
  }
}
