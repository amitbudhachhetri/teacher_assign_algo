#gpt_code
import 'package:flutter/material.dart';

void main() {
  runApp(AirdropTokenApp());
}

class AirdropTokenApp extends StatefulWidget {
  @override
  _AirdropTokenAppState createState() => _AirdropTokenAppState();
}

class _AirdropTokenAppState extends State<AirdropTokenApp> {
  bool _isDarkTheme = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AirdropToken',
      theme: _isDarkTheme ? ThemeData.dark() : ThemeData.light(),
      home: HomeScreen(
        isDarkTheme: _isDarkTheme,
        toggleTheme: () {
          setState(() {
            _isDarkTheme = !_isDarkTheme;
          });
        },
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final bool isDarkTheme;
  final VoidCallback toggleTheme;

  HomeScreen({required this.isDarkTheme, required this.toggleTheme});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 0 ? LoginPage() : MiningPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.login),
            label: 'Login',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_tree), // Updated icon
            label: 'Mining',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black, Colors.green],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.airplanemode_active, size: 100, color: Colors.white),
            SizedBox(height: 20),
            Text(
              'Welcome to AirdropToken',
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
            SizedBox(height: 10),
            Text(
              'Free crypto mining and airdrops',
              style: TextStyle(color: Colors.white70),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MiningPage()),
                );
              },
              child: Text('Create your Account'),
              style: ElevatedButton.styleFrom(primary: Colors.green),
            ),
            SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MiningPage()),
                );
              },
              child: Text('Login', style: TextStyle(color: Colors.green)),
            ),
          ],
        ),
      ),
    );
  }
}

class MiningPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Hello, User!', style: TextStyle(color: Colors.white)),
          SizedBox(height: 20),
          Text('2.11470 LUM', style: TextStyle(fontSize: 36, color: Colors.green)),
          SizedBox(height: 20),
          CircularProgressIndicator(value: 0.08),
          SizedBox(height: 10),
          Text('Mining: 8%', style: TextStyle(color: Colors.white)),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsPage(
                    toggleTheme: () {}, // Pass appropriate function
                    isDarkTheme: true, // Pass the appropriate theme state
                  ),
                ),
              );
            },
            child: Text('Go to Settings'),
          ),
        ],
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  final VoidCallback toggleTheme;
  final bool isDarkTheme;

  SettingsPage({required this.toggleTheme, required this.isDarkTheme});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Settings', style: TextStyle(fontSize: 24, color: Colors.white)),
          SwitchListTile(
            title: Text('Dark Theme', style: TextStyle(color: Colors.white)),
            value: isDarkTheme,
            onChanged: (bool value) {
              toggleTheme();
            },
            activeColor: Colors.green,
          ),
          ListTile(title: Text('KYC', style: TextStyle(color: Colors.white))),
          ListTile(title: Text('Profile settings', style: TextStyle(color: Colors.white))),
          ListTile(title: Text('Mining team', style: TextStyle(color: Colors.white))),
          ListTile(title: Text('Bonus', style: TextStyle(color: Colors.white))),
        ],
      ),
    );
  }
}