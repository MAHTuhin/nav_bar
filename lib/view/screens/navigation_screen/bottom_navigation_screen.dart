import 'package:flutter/material.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> _pageview = <Widget>[
    Center(
      child: Container(
        height: 200,
        width: 200,
        color: Colors.green,
        child: Text('Home', style: TextStyle(color: Colors.white)),
      ),
    ),
    Center(
      child: Container(
        height: 200,
        width: 200,
        color: Colors.green,
        child: Text('Add', style: TextStyle(color: Colors.white)),
      ),
    ),
    Center(
      child: Container(
        height: 200,
        width: 200,
        color: Colors.green,
        child: Text('Profile', style: TextStyle(color: Colors.white)),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BottomNavBar'),
      ),
      body: SafeArea(child: _pageview.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home',),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        selectedFontSize: 20,
        selectedIconTheme: IconThemeData(color: Colors.green, size: 40),
        selectedItemColor: Colors.green,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        mouseCursor: SystemMouseCursors.grab,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
