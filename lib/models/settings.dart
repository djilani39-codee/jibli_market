class Settings {
  String? appName;

  Settings([this.appName]);

  factory Settings.fromJSON(Map<String, dynamic> jsonMap) =>
      Settings(jsonMap['app_name']);

  Map toMap() {
    var map = <String, dynamic>{};
    map["app_name"] = appName;
    return map;
  }
}
