import 'package:scaffold/core/enums/currencies_enum.dart';
import 'package:scaffold/core/helpers/currency_helper.dart';

extension DoubleExtension on double {
  String formatCurrency({
    int? decimalDigits,
    CurrenciesEnum currency = CurrenciesEnum.ngn,
    bool? isDebit,
  }) {
    return CurrencyHelper.format(
      currency: currency,
      decimalDigits: decimalDigits,
      isDebit: isDebit,
    ).format(this);
  }
}
