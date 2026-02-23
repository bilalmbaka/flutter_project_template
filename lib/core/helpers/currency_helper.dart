import 'package:intl/intl.dart';
import 'package:wastemonie_mobile_app_v2/core/enums/currencies_enum.dart';

class CurrencyHelper {
  static NumberFormat format({
    CurrenciesEnum currency = CurrenciesEnum.ngn,
    int? decimalDigits,
    bool? isDebit,
  }) {
    // Add extra spacing (e.g., a non-breaking space) after the currency symbol for better visual separation.
    return NumberFormat.currency(
      locale: currency.locale,
      symbol:
          '${currency.symbol}\u00A0${isDebit != null ? (isDebit ? "-" : "+") : ""}', // Currency symbol with non-breaking space
      decimalDigits: decimalDigits ?? currency.decimalDigits,
    );
  }
}
