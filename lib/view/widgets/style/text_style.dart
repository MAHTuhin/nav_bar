

import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';

TextStyle  CustomTextStyle(context){
  return TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: Color(111827),
  );
}
//========================== TextField Style =================================//

InputDecoration AppInputDecoration(text, labeltext, icon){
  return InputDecoration(
    focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: colorButtonBg,width: 1 )
    ),
    fillColor: colorTextButton,
    filled: true,
    contentPadding: EdgeInsets.fromLTRB(20, 10, 10, 20),
    enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: colorTextButton,width: 0 )
    ),
    border: OutlineInputBorder(),
    labelText: labeltext,
    hintText: text,
    prefixIcon: icon,
    suffixIcon: Icon(Icons.clear),
  );
}