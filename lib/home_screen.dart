import 'package:evently/providers/auth_provider.dart';
import 'package:evently/providers/home_povider.dart';
import 'package:evently/tabs/favorite_tab.dart';
import 'package:evently/tabs/home_tab.dart';
import 'package:evently/tabs/profile_tab.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var authProvider = Provider.of<AuthProvider>(context);
    return ChangeNotifierProvider(
      create: (context) => HomePovider(),
      builder: (context, child) {
        var provider = Provider.of<HomePovider>(context);
        return Scaffold(
          appBar: AppBar(
            actions: [
              ImageIcon(AssetImage('images/sun.png'), color: Colors.blue),
              SizedBox(width: 8),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Color.fromRGBO(14, 58, 153, 1),
                ),
                child: Text(
                  'EN',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
              ),
              SizedBox(width: 8),
            ],
            title: ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                'Welcome Back ✨',
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              subtitle: authProvider.userModel == null
                  ? Text(
                      'Loading...',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : Text(
                      authProvider.userModel!.name,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: provider.selectedIndex,
            onTap: (value) {
              setState(() {
                provider.changeIndex(value);
              });
            },
            elevation: 0,
            items: [
              BottomNavigationBarItem(
                backgroundColor: Theme.of(context).colorScheme.surface,
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                backgroundColor: Theme.of(context).colorScheme.surface,
                icon: Icon(Icons.favorite_border),
                label: 'favorite',
              ),
              BottomNavigationBarItem(
                backgroundColor: Theme.of(context).colorScheme.surface,
                icon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
          body: tabs[provider.selectedIndex],
          floatingActionButton: FloatingActionButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            onPressed: () {
              Navigator.pushNamed(context, 'addEvent');
            },
            child: Icon(Icons.add, color: Colors.white, size: 35),
          ),
        );
      },
    );
  }

  List<Widget> tabs = [HomeTab(), FavoriteTab(), ProfileTab()];
}
