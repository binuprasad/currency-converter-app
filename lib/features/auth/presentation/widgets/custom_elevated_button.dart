import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.onPress,
    required this.buttonName,
  });
  final void Function()? onPress;
  final String buttonName;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:MediaQuery.of(context).size.width ,
      height:MediaQuery.of(context).size.height*0.07 ,
      child: ElevatedButton(
        onPressed: onPress,
      
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: Colors.white,
      
          padding: EdgeInsets.symmetric(
            // horizontal: MediaQuery.of(context).size.width,
            // vertical: 10,
          ),
          textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        child: Text(
          buttonName,
          style: TextStyle(fontSize: 16, color: Colors.black),
        ),
      ),
    );
  }
}