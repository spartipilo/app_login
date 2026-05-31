import 'package:flutter/material.dart';
import 'package:app_login/colors/colors.dart';

class TextformWidget extends StatefulWidget {
  const TextformWidget({
    super.key,
    required this._controller,
    required this._label,
    required this._testoValidatore,
  });

  final TextEditingController _controller;
  final String _testoValidatore;
  final String _label;

  @override
  State<TextformWidget> createState() => _TextformWidgetState();
}

class _TextformWidgetState extends State<TextformWidget> {
  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget._controller,
      obscureText: widget._label == 'Password' && obscurePassword,
      style: TextStyle(color: testoPrimario),
      validator: (s) {
        if (s == null || s.isEmpty) {
          return widget._testoValidatore; //  'Inserisci la tua email';
        }
        return null;
      },
      decoration: InputDecoration(
        filled: true,
        border: InputBorder.none,
        fillColor: Color(0xFF1E293B),
        label: Text(widget._label, style: TextStyle(color: testoSecondario)),
        suffixIcon: widget._label == 'Password'
            ? IconButton(
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
                icon: Icon(
                  obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: testoSecondario,
                ),
              )
            : Icon(Icons.email, color: testoSecondario),
      ),
    );
  }
}
