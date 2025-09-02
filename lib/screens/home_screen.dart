import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travel_app/providers/trip_providers.dart';
import 'package:travel_app/screens/washlist_screen.dart';
import 'main_content_screen.dart';
import 'trip_list_screen.dart';
import '../providers/wishlist_provider.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    MainContentScreen(),
    TripListScreen(),
    WishlistScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TripProvider>(context, listen: false).loadTrips();
      Provider.of<WishlistProvider>(context, listen: false).loadWishlist();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
       items: [
  BottomNavigationBarItem(
    icon: Icon(Icons.dashboard_rounded,), 
    label: 'Explore',
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.flight_takeoff_rounded), 
    label: 'Trips',
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.favorite_outline_rounded), 
    label: 'Wishlist',
  ),

],

      ),
    );
  }
}