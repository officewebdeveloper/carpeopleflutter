abstract class BaseConfig {
  String get apiUrl;
  String get cdnUrl;
  bool get reportErrors;
}

class DevConfig implements BaseConfig {
  @override
  String get apiUrl => "https://sdb.appfinder.link";

  @override
  String get cdnUrl => "https://cdn.appfinder.link";

  @override
  bool get reportErrors => false;
}

class StagingConfig implements BaseConfig {
  @override
  String get apiUrl => "https://ssb.appfinder.link";

  @override
  String get cdnUrl => "https://cdn.appfinder.link";

  @override
  bool get reportErrors => true;
}

class SPBConfig implements BaseConfig {
  @override
  String get apiUrl => "https://spb.appfinder.link";

  @override
  String get cdnUrl => "https://cdn.appfinder.link";

  @override
  bool get reportErrors => true;
}

class ProdConfig implements BaseConfig {
  @override
  String get apiUrl => "https://admin.swappy.ae";

  @override
  String get cdnUrl => "https://cdn.swappy.ae";

  @override
  bool get reportErrors => true;
}
