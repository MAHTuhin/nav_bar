
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 1; // Default to Add Task

  static const List<Widget> _widgetOptions = <Widget>[
    Text('Home Page'),
    Text('Add Task Page'),
    Text('Profile Page'),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bottom Navigation Example'),
      ),
      body: SafeArea(
        child: Center(
          child: _widgetOptions.elementAt(_selectedIndex),
        ),
      ),
      bottomNavigationBar: Container(
        height: 100,
        width: double.infinity,
        child: BottomNavigationBar(
          items:  <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'My Tasks',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle,),
              label: 'Add Task',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
         showSelectedLabels: false,
         selectedIconTheme:IconThemeData(
           //shadows: ,
           color: Colors.blue, // Set the color of the selected icon
           size: 36,         // Set the size of the selected icon
         ),
         // selectedIconTheme: IconThemeData(color: Colors.blue, size: 30.0,),
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.green,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}