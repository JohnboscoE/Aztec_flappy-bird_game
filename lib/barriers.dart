import 'package:flutter/material.dart';


class MyBarrier extends StatelessWidget {
  final size;

  MyBarrier({this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: size,
      decoration: BoxDecoration(
        color: Color(0xFF9CA4F0),
        //color: Color(0xFF9CA4F0),
        border: Border.all(
          width: 10,
          color: Color(0xFFB0AFF7).withOpacity(0.9) // slightly darker looking
          ,
        ),
        borderRadius: BorderRadius.circular(10)
      ),
    );
  }
}
