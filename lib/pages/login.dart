import 'package:app_login/colors/colors.dart';
import 'package:app_login/pages/home_page.dart';
import 'package:app_login/services/get_users.dart';
import 'package:app_login/widgets/snackbar_widget.dart';
import 'package:app_login/widgets/textform_widget.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _inputEmail = TextEditingController();
  final TextEditingController _inputPassword = TextEditingController();
  dynamic data = [];

  final _formKey = GlobalKey<FormState>();

  Future<bool> getPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLogged') ?? false;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkLogin();
    });
  }

  Future<void> checkLogin() async {
    final bool valBool = await getPrefs();
    if (valBool) {
      Navigator.pushNamed(context, '/home');
    }
  }

  Future<void> submit() async {
    final prefs = await SharedPreferences.getInstance();

    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    try {
      final response = await GetUsers(
        inputEmail: _inputEmail,
        inputPassword: _inputPassword,
      ).getUsers();

      if (!mounted) return;
      if (response.data['status'] == 200) {
        await prefs.setBool('isLogged', true);

        if (!mounted) return;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => HomePage(res: response)),
        );
      } else {
        SnackbarWidget.show(
          context: context,
          message: "Attenzione: email o password non validi",
          type: TypeMessage.error,
        );
      }
    } catch (e) {
      if (!mounted) return;
      SnackbarWidget.show(
        context: context,
        message: "Errore di rete o server",
        type: TypeMessage.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundPrincipale,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Center(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "LOGO APP",
                      style: TextStyle(
                        color: testoPrimario,
                        fontSize: 48,
                        fontFamily: 'Times New Roman',
                      ),
                    ),
                    SizedBox(height: 100),
                    TextformWidget(
                      controller: _inputEmail,
                      label: 'Email',
                      testoValidatore: 'Inserisci la tua email',
                    ),
                    SizedBox(height: 20),
                    TextformWidget(
                      controller: _inputPassword,
                      label: 'Password',
                      testoValidatore: 'Inserisci la tua password',
                    ),

                    SizedBox(height: 50),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => submit(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: backgroundSecondario,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              shadowColor: backgroundSecondario,
                            ),
                            child: Text(
                              "Accedi",
                              style: TextStyle(
                                color: testoPrimario,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () => {
                        _formKey.currentState?.clearError(),
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                Scaffold(appBar: AppBar(title: Text("$data"))),
                          ),
                        ),
                      },
                      child: Text(
                        "Non hai ancora un account? Iscriviti",
                        style: TextStyle(
                          color: testoPrimario,
                          decoration: TextDecoration.underline,
                          decorationColor: testoPrimario,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
