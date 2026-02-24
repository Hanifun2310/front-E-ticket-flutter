import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/auth/home/call_page.dart';
import 'package:flutter_application_1/pages/auth/home/chat_page.dart';
import 'package:flutter_application_1/pages/auth/home/home_page.dart';
import 'package:flutter_application_1/pages/auth/home/story_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, required this.title});
  final String title;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentState = 0;

final List<Widget> _pages = [
  HomePage(title: "home",),
  ChatPage(title: 'Chat Page',),
  CallPage(title: 'Call Page'),
  HistoryPage(title: 'History Page'),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentState,
        children: _pages, 
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 146, 37, 37),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 74, 67, 67).withValues(alpha: 0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.black,
          currentIndex: _currentState,
          onTap: (index) {
            setState(() {
              _currentState = index;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.call),
              label: 'Call',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'History',
            ),
          ],
        )
      ),
    );
  }
}