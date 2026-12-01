import 'package:flutter/material.dart';

import '../widgets/sign_out_dialog.dart';
import 'home_tab.dart';
import 'profile_tab.dart';
import 'search_tab.dart';

// Holds the bottom navigation bar and the data shared between the tabs.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key, required this.username});

  final String username;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedTab = 0;

  // Names of favourite restaurants. It is kept here (not inside one tab)
  // so Home, Search and Profile always show the same favourites.
  final Set<String> _favourites = {};

  void _toggleFavourite(String name) {
    setState(() {
      // remove() returns false if the name wasn't there, so we add it
      if (!_favourites.remove(name)) {
        _favourites.add(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeTab(
        username: widget.username,
        favourites: _favourites,
        onToggleFavourite: _toggleFavourite,
        onSignOut: () => confirmSignOut(context),
      ),
      SearchTab(favourites: _favourites, onToggleFavourite: _toggleFavourite),
      ProfileTab(username: widget.username, favourites: _favourites),
    ];

    return Scaffold(
      // IndexedStack keeps each tab alive (scroll position and search text)
      body: SafeArea(
        child: IndexedStack(index: _selectedTab, children: tabs),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) {
          FocusScope.of(context).unfocus(); // close the keyboard
          setState(() => _selectedTab = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
