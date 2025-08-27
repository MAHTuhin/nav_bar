import 'package:flutter/material.dart';


class BottomNavExample extends StatefulWidget {
  @override
  _BottomNavExampleState createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BottomNavExample> {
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

      body:SafeArea(child: _pageview.elementAt(_selectedIndex)),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(
              icon: Icons.home,
              selected: _selectedIndex == 0,
              onTap: () {},
            ),
            _navItem(
              icon: Icons.add,
              label: "Add Task",
              selected: _selectedIndex == 1,
              onTap: () => {},
            ),
            _navItem(
              icon: Icons.person_outline,
              selected: _selectedIndex == 2,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    String? label,
    bool selected = false,
    required VoidCallback onTap,
  }) {

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.white ,
              size: 28,
            ),
          ),
          if (label != null)
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.black87,
              ),
            ),
        ],
      ),
    );
  }
}
