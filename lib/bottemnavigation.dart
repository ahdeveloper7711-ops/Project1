import 'package:hsgdhjh/Homefile.dart';
import 'package:hsgdhjh/completedfile.dart';
import 'package:hsgdhjh/deletedfile.dart';
import 'package:flutter/material.dart';
class Bottemnavigation extends StatefulWidget {
  const Bottemnavigation({super.key});

  @override
  State<Bottemnavigation> createState() => _BottemnavigationState();
}

class _BottemnavigationState extends State<Bottemnavigation> {
  int _selectIndex= 0;
  final List<Widget> _pages=[
    Homefile(),
    Completedfile(),
    Deletedfile(),

  ];
  void _onItemTapped(int index){
    setState(() {
      _selectIndex=index;
    });
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectIndex],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectIndex,
          backgroundColor: Colors.green[400],
          onTap: _onItemTapped,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),
              backgroundColor: Colors.green[400],
              label: "Home",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.check_circle_outline),
              backgroundColor: Colors.green[400],
              label: "Completed",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.delete_outline),
              backgroundColor: Colors.green[400],
              label: "Deleted",
            ),
          ]),
    );
  }
}
