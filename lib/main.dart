import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gojek_anyar/chat_screen.dart';
import 'package:gojek_anyar/home_screen.dart';
import 'package:gojek_anyar/menu_lainnya.dart';
import 'package:gojek_anyar/orders_screen.dart';
import 'package:gojek_anyar/promos_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Color(0xFF008880C),
      statusBarIconBrightness:
      Brightness.light,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override  
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override  
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    HomeScreen(),
    PromosScreen(),
    OrdersScreen(),
    ChatScreen(),
  ];
  @override  
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(child: _pages[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/home-icon.svg', width: 24),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/promos-icon.svg', width: 24),
            label: 'Promos',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/orders-icon.svg', width: 24),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/chat-icon.svg', width: 24),
            label: 'Chat',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Color(0xF008880C),
        showUnselectedLabels: true,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      );
  }
}
