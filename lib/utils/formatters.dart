import 'package:intl/intl.dart';

String formatDateShort(DateTime dt) {
  return DateFormat('dd/MM/yyyy').format(dt);
}
