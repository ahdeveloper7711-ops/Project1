import 'package:flutter/material.dart';
class Completedfile extends StatefulWidget {
  const Completedfile({super.key});

  @override
  State<Completedfile> createState() => _CompletedfileState();
}

class _CompletedfileState extends State<Completedfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text("Completed Task", style: TextStyle(fontWeight:
        FontWeight.bold,
            fontSize: 30,
            color: Colors.white),),
      ),
      body:  Center(
        child: Text("No Completed Task Yet!",style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),),
      ),

    );
  }
}
