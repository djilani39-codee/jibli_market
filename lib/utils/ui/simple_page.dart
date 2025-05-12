import 'package:flutter/material.dart';

class SimplePage extends StatelessWidget {
  final List<Widget> widgets;
  final String? title;

  const SimplePage(this.widgets, {Key? key, this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(title ?? ''),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: widgets.map((e) => e).toList(),
          ),
        ),
      ),
    );
  }
}
