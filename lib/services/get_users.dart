import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class GetUsers {
  GetUsers({required this._inputEmail, required this._inputPassword});

  final TextEditingController _inputEmail;
  final TextEditingController _inputPassword;

  final dio = Dio();

  Future<Response> getUsers() async {
    final response = await dio.post(
      'http://localhost:3000',
      data: {"email": _inputEmail.text, "password": _inputPassword.text},
    );

    return response;
  }
}
