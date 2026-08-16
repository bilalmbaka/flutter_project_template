import 'package:scaffold/core/enums/currencies_enum.dart';
import 'package:scaffold/core/helpers/currency_helper.dart';

extension IntegerExtension on int {
  String formatCurrency({
    int? decimalDigits,
    CurrenciesEnum currency = CurrenciesEnum.ngn,
  }) {
    return CurrencyHelper.format(
      currency: currency,
      decimalDigits: decimalDigits,
    ).format(this);
  }
}
