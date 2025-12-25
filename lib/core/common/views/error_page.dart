import 'package:flutter/material.dart';

class ErrorPage extends StatelessWidget {
  const ErrorPage({
    required this.data,
    super.key,
  });
  final String data;

  @override
  Widget build(BuildContext context) {
    print(data);
    return Scaffold(body: Center(child: Text(data)));
  }
}
