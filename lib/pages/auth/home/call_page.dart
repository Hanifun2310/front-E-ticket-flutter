import 'package:flutter/material.dart';

class CallPage extends StatefulWidget {
  const CallPage({super.key, required this.title});
  final String title;

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: const Center(
        child: Text('Call Page'),
      ),
    );
  }
}
