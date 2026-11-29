import 'package:asro_flutter/core/app/env_variables.dart';
import 'package:flutter/material.dart';

class AsrooStore extends StatelessWidget {
  const AsrooStore({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: EnvVariables.instance.debugmode,
      theme: ThemeData(
 
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  Scaffold(appBar: AppBar(title: const Text('Asroo Store'),), body: const Center(child: Text('Welcome to Asroo Store!'))),
    );
  }
}
 