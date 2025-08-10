import 'package:timezone/timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
class DateTimeHelper{
  static bool isInitiliazed = false;
  static late Location makassarLocation;

  static Future<void> initInstance() async {
    if(!isInitiliazed){
      tz.initializeTimeZones();
      makassarLocation = getLocation("Asia/Makassar");
      DateTimeHelper.isInitiliazed = true;
    }
  }

  static String getCurrentMakassarTime() {
    return TZDateTime.now(DateTimeHelper.makassarLocation).toIso8601String();
  }

  static DateTime getDateTimeMakkassarTime() {
    return TZDateTime.now(DateTimeHelper.makassarLocation);
  }

  static DateTime parseMakassarTime(String formattedString) {
    return TZDateTime.parse(makassarLocation, formattedString);
  }
}

Map<String,String> monthNameMap = {
  "01":"Januari",
  "02":"Februari",
  "03":"Maret",
  "04":"April",
  "05":"Mei",
  "06":"Juni",
  "07":"Juli",
  "08":"Agustus",
  "09":"September",
  "10":"Oktober",
  "11":"November",
  "12":"Desember"
};