import 'package:currency_converter_app/constant/currency_constant.dart';
import 'package:flutter/material.dart';

class CurrencyNotifier extends ChangeNotifier {
  int? _value;
  String? _currentCurrency;
  String? _result;

  set value(int? value) => _value = value;
  set currentCurrency(String? currency) => _currentCurrency = currency;
  String? get result => _result;

  void calculateCurrency() {
    if (_value != null && _currentCurrency != null) {
      checkCurrency();
    } else {
      _result = '0';
    }
    notifyListeners();
  }

  void checkCurrency() {
    switch (_currentCurrency) {
      case 'EUR':
        _result = '$_value USD = ${_value! * CurrencyConstant.EUR} EUR';
        break;
      case 'PLN':
        _result = '$_value USD = ${_value! * CurrencyConstant.PLN} PLN';
        break;
      case 'CAD':
        _result = '$_value USD = ${_value! * CurrencyConstant.CAD} CAD';
        break;
      case 'UAH':
        _result = '$_value USD = ${_value! * CurrencyConstant.UAH} UAH';
        break;
      default:
        _result = null;
    }
  }
}
