import 'package:evently/providers/auth_provider.dart';
import 'package:evently/providers/provider_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var authProvider = Provider.of<AuthProvider>(context);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('images/route.png'),
          ),
          SizedBox(height: 16),
          Text(
            authProvider.userModel?.name ?? 'Guest User',
            style: Theme.of(context).textTheme.displayLarge,
          ),
          Text(
            authProvider.userModel?.email ?? 'guest@example.com',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 32),
          ListTile(
            title: Text(
              'Dark mode',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            trailing: Consumer<ProviderTheme>(
              builder: (context, themeProvider, _) => Switch(
                value: themeProvider.themeMode == ThemeMode.dark,
                onChanged: (val) {
                  themeProvider.changeTheme(
                    val ? ThemeMode.dark : ThemeMode.light,
                  );
                },
              ),
            ),
          ),
          Divider(),
          ListTile(
            title: Text(
              'Language',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            trailing: Icon(Icons.arrow_forward_ios, color: Colors.black),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            title: Text('Logout', style: Theme.of(context).textTheme.bodyLarge),
            trailing: Icon(Icons.logout, color: Colors.red),
            onTap: () async {
              await authProvider.signOut();
              Navigator.pushReplacementNamed(context, 'login');
            },
          ),
        ],
      ),
    );
  }
}
