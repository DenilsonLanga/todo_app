// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class NoConnection extends StatelessWidget {
  final String message;
  final ElevatedButton btn;
  const NoConnection({
    super.key,
    required this.message,
    required this.btn,
  });

   @override
   Widget build(BuildContext context) {
       return  Center(
        child: Column(  
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/no_connec.jpg'),
            SizedBox(height: 20,),
            Text(message),
            SizedBox(height: 20,),
            btn
          ],
        ),
      );
  }
}
