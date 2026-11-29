import 'dart:io';

import 'package:asro_flutter/asro_store.dart';
import 'package:asro_flutter/core/app/env_variables.dart'; 
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async {

WidgetsFlutterBinding.ensureInitialized();

await EnvVariables.instance.init(envType1: EnvTypeEnum.development);

SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((_) {
    runApp(const AsrooStore()); 
});

  // DevicePreview.enable();

}

