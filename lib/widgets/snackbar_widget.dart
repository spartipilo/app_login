import 'package:flutter/material.dart';
import 'package:app_login/colors/colors.dart';

enum TypeMessage { error, success }

class SnackbarWidget {
  static void show({
    required BuildContext context,
    required String message,
    required TypeMessage type,
  }) {
    late Color colore;
    if (type == TypeMessage.error) {
      colore = errore;
    } else if (type == TypeMessage.success) {
      colore = Colors.green;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(
            color: testoPrimario,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: colore,
      ),
    );
  }
}
