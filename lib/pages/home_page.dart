import 'package:app_login/pages/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, this.res});
  final dynamic res;

  Future<void> _deletePrefsIsLogged() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('isLogged');
  }

  String _getName(Providers user) {
    if (res != null && res.data.length != 0) {
      return "Benvenuto, ${res.data['user']['name']}";
    }

    return "Benvenuto, ${user.username}";
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<Providers>();
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.exit_to_app),
                title: Text("Esci"),
                onTap: () => {
                  _deletePrefsIsLogged(),
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/exit',
                    (r) => false,
                  ),
                },
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(title: Text(_getName(user))),
    );
  }
}
