import 'package:flutter/material.dart';
import '../core/l10n.dart';
import 'favorites.dart';
import 'home.dart';
import 'notifications.dart';
import 'profile.dart';
import 'orders/cart_screen.dart';

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
   final pages = [const HomeScreen(), const FavoritesScreen(), CartScreen(), const NotificationsScreen(), const ProfileScreen()];
const keys = ['home', 'favorites', 'cart', 'notifications', 'profile'];
const icons = [Icons.home_outlined, Icons.favorite_border, Icons.shopping_cart_outlined, Icons.notifications_none, Icons.person_outline];
    return Scaffold(
      appBar: AppBar(title: Text(context.tr(keys[index]))),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: [
          for (var i = 0; i < 5; i++)
            NavigationDestination(icon: Icon(icons[i]), label: context.tr(keys[i])),
        ],
      ),
    );
  }
}
