import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied()
abstract class Env {
  @EnviedField(varName: 'MAPS_API', obfuscate: true)
  static final mapsApi = _Env.mapsApi;
}
