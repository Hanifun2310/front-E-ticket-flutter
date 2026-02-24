import 'package:flutter/material.dart';

class HistoryPage extends StatefulWidget {
  final String title;
  const HistoryPage({super.key, required this.title});

    @override
    State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
    @override
    Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: const Center(
        child: Text('History Page'),
      ),
    );
}
}
