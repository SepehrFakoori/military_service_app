import 'package:persian_datetime_picker/persian_datetime_picker.dart';

extension JalaliExtensions on Jalali {
  String formatYMDDate() {
    final f = formatter;
    return '${f.dd} ${f.mN} ${f.yyyy}';
  }
}
