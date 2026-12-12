/// Open Location Code (Plus Code), 10 digits: 8 characters, '+', 2 characters.
String plusCode(double lat, double lng) {
  const alphabet = '23456789CFGHJMPQRVWX';
  final la = (lat + 90).clamp(0.0, 179.9999999).toDouble();
  var ln = lng + 180;
  while (ln >= 360) {
    ln -= 360;
  }
  while (ln < 0) {
    ln += 360;
  }
  final latInt = (la * 8000).floor();
  final lngInt = (ln * 8000).floor();
  const units = [160000, 8000, 400, 20, 1];
  final buffer = StringBuffer();
  for (var k = 0; k < units.length; k++) {
    buffer.write(alphabet[(latInt ~/ units[k]) % 20]);
    buffer.write(alphabet[(lngInt ~/ units[k]) % 20]);
    if (k == 3) buffer.write('+');
  }
  return buffer.toString();
}
