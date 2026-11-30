import 'package:asro_flutter/core/app/connectivity_cotroller.dart';
import 'package:asro_flutter/core/app/env_variables.dart';
import 'package:asro_flutter/core/common/screens/no_network.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class AsrooStore extends StatelessWidget {
  const AsrooStore({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    
    return ValueListenableBuilder(
      valueListenable: ConnectivityCotroller.instance.isConnected,
      builder: (__, value, _) {
        if (value) {
          return MaterialApp(
            title: 'Flutter Demo',
            debugShowCheckedModeBanner: EnvVariables.instance.debugmode,
            theme: ThemeData(
              colorScheme: .fromSeed(seedColor: Colors.deepPurple),
           useMaterial3: true
            ),
            builder: (context, widget) {
              return Scaffold(
                body: Builder(
                  builder: (context) {
                    ConnectivityCotroller.instance.init();
                    return widget!;
                  },
                ),
              );
            },
            home: Scaffold(
              appBar: AppBar(title: const Text('Asroo Store')),
              body: const Center(child: Text('Welcome to Asroo Store!')),
            ),
          );
        } else {
          return MaterialApp(home: NoNetwork());
        }
      },
    );
  }
}
