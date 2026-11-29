import 'package:flutter_dotenv/flutter_dotenv.dart';
enum EnvTypeEnum { development, production }
class EnvVariables {
EnvVariables._();
static final EnvVariables _instance = EnvVariables._();
  static EnvVariables get instance => _instance;
String _envType = '';
 Future<void> init({required EnvTypeEnum envType1}) async {

switch (envType1) {
    case EnvTypeEnum.development:
    try {
      await dotenv.load(fileName: '.env.dev');
    } catch (e) {
      print('Error loading development environment variables: $e');
    }
    case EnvTypeEnum.production:
      await dotenv.load(fileName: '.env.prod');
      
  }
    _envType = dotenv.get( 'ENV_TYPE');
}

 bool get debugmode => _envType == 'development';
  }