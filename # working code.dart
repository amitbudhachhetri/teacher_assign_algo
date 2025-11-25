# working code
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(AirdropTokenApp());
}

class AirdropTokenApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AirdropToken',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system, // Use system theme mode
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.airplanemode_active, size: 100, color: Colors.green),
            SizedBox(height: 20),
            Text('Welcome to AirdropToken',
                style: TextStyle(fontSize: 24, color: Colors.green)),
            SizedBox(height: 10),
            Text('Free crypto mining and airdrops',
                style: TextStyle(color: Colors.white70)),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => RegisterPage()),
                );
              },
              child: Text('Create your Account'),
              style: ElevatedButton.styleFrom(primary: Colors.green),
            ),
            SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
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

class RegisterPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
      body: Center(child: Text('Registration Form Here')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Logic to register the user
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MiningPage()),
          );
        },
        child: Icon(Icons.check),
      ),
    );
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Center(child: Text('Login Form Here')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Logic to log the user in
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MiningPage()),
          );
        },
        child: Icon(Icons.check),
      ),
    );
  }
}

class MiningPage extends StatefulWidget {
  @override
  _MiningPageState createState() => _MiningPageState();
}

class _MiningPageState extends State<MiningPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mining')),
      body: Center(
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
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          switch (index) {
            case 0:
              Navigator.push(context, MaterialPageRoute(builder: (context) => AirdropsPage()));
              break;
            case 1:
              Navigator.push(context, MaterialPageRoute(builder: (context) => RewardsPage()));
              break;
            case 2:
              Navigator.push(context, MaterialPageRoute(builder: (context) => MiningPage()));
              break;
            case 3:
              Navigator.push(context, MaterialPageRoute(builder: (context) => GamingPage()));
              break;
            case 4:
              Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage()));
              break;
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.airplanemode_active), // Airdrops icon
            label: 'Airdrops',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star), // Rewards icon
            label: 'Rewards',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.hammer), // Mining icon
            label: 'Mining',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.videogame_asset), // Gaming icon
            label: 'Gaming',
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

class AirdropsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Airdrops')),
      body: Center(
        child: Text('This feature is coming soon!'),
      ),
    );
  }
}

class RewardsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rewards')),
      body: Center(
        child: Text('This feature is coming soon!'),
      ),
    );
  }
}

class GamingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gaming')),
      body: Center(
        child: Text('This feature is coming soon!'),
      ),
    );
  }
}

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDarkTheme = false;

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  _loadThemePreference() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkTheme = prefs.getBool('isDarkTheme') ?? false;
    });
  }

  _toggleTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkTheme = !_isDarkTheme;
      prefs.setBool('isDarkTheme', _isDarkTheme);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SwitchListTile(
              title: Text('Dark Theme'),
              value: _isDarkTheme,
              onChanged: (value) {
                _toggleTheme();
              },
              activeColor: Colors.green,
            ),
            ListTile(title: Text('KYC')),
            ListTile(title: Text('Profile settings')),
            ListTile(title: Text('Mining team')),
            ListTile(title: Text('Bonus')),
          ],
        ),
      ),
    );
  }
}