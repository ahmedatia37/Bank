import 'package:bankapp/home.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Container(
       width: double.infinity,
       decoration: const BoxDecoration(
         gradient: LinearGradient(
             colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
         begin: Alignment.topCenter,
           end: Alignment.bottomCenter,
         ),
       ),
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           const Icon(
               Icons.account_balance,
           size: 100,
           color: Colors.white,
           ),
           const SizedBox(height: 150,),
           ElevatedButton(
             style: ElevatedButton.styleFrom(
               backgroundColor: Colors.white,
               foregroundColor: Colors.deepPurple,
               padding: const EdgeInsets.symmetric(horizontal: 100 , vertical: 15),
               shape: RoundedRectangleBorder(
                 borderRadius: BorderRadius.circular(12)
               ),
             ),
               onPressed:(){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context)=> const Home()),);
               },
             child: const Text('Log in',
             style: TextStyle(
               fontWeight: FontWeight.bold,
               fontSize: 18,
             ),
             ),
           ),
           const SizedBox(height: 30,),
           ElevatedButton(
             style: ElevatedButton.styleFrom(
               backgroundColor: Colors.white,
               foregroundColor: Colors.deepPurple,
               padding: const EdgeInsets.symmetric(horizontal: 100 , vertical: 15),
               shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(12)
               ),
             ),
             onPressed:(){
               //   Navigator.push(
               //     context,
               //     MaterialPageRoute(builder: (context)=> const),);
             },
             child: const Text('Register',
               style: TextStyle(
                 fontWeight: FontWeight.bold,
                 fontSize: 16,
                 color: Colors.black,
               ),
             ),
           ),
         ],
       ),
     ),
    );
  }
}
