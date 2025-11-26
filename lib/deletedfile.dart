import 'package:flutter/material.dart';
class Deletedfile extends StatefulWidget {
  const Deletedfile({super.key});

  @override
  State<Deletedfile> createState() => _DeletedfileState();
}

class _DeletedfileState extends State<Deletedfile> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: Colors.green,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.blue,
          title: Text("Deleted Task", style: TextStyle(fontWeight:
          FontWeight.bold,
              fontSize: 30,
              color: Colors.white),),
        ),
        body:  Center(
          child: Text("No deleted Task Yet!",style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),),
        )
    );
  }
}
