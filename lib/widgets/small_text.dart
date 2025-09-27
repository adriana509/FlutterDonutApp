import "package:flutter/cupertino.dart";

class SmallText extends StatelessWidget {
  final Color? color;
  final String text;
  double size;
  double height;
  SmallText ({super.key, this.color= const Color.fromARGB(255, 255, 182, 222), 
    required this.text, 
    this.size = 15,
    this.height=1.2
    });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,//like overflow
      style: TextStyle(
      fontFamily: 'Roboto',
      color:color,
      fontSize: size ,
      height: height,
      fontWeight: FontWeight.w900
     ),
    );
  }
}