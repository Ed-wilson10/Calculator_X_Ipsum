import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:math_expressions/math_expressions.dart';

class CalculatorProvider extends ChangeNotifier {
  String _display = "0";
  String _expression = "";
  bool _shouldReplace = false;

  String get display => _display;
  String get expression => _expression;

  void clear() {
    _display = "0";
    _expression = "";
    notifyListeners();
  }

  void onButtonPressed(String value) {
    if (value == "C") {
      clear();
    } else if (value == "=") {
      calculate();
    } else if (value == '√') {
      squareRoot();
    } else if (value == "⌫") {
      backspace();
    } else if (value == '1/x') {
      reciprocal();
    } else if (value == 'x²') {
      squared();
    } else if (value == '±') {
      toggleSign();
    } else if (value == '.') {
      if (!_display.contains('.')) {
        _display = _display + '.';
        _expression = _display;
        notifyListeners();
      }
  } else {
  // what shows on display — keep symbols
  String displayValue = value;
  
  // what goes into expression for math — convert symbols
  String mathValue = value;
  if (value == '÷') mathValue = '/';
  if (value == '×') mathValue = '*';

  if (_shouldReplace || _display == '0') {
    _display = displayValue;
    _expression = mathValue;
    _shouldReplace = false;
  } else {
    _display = _display + displayValue;
    _expression = _expression + mathValue;
  }
  notifyListeners();
}

  }

  void backspace() {
    if (_display == 'Error') {
      _display = '0';
      _expression = '';
      notifyListeners();
      return;
    }
    if (_display.length <= 1) {
      _display = '0';
    } else {
      _display = _display.substring(0, _display.length - 1);
    }
    _expression = _display;
    notifyListeners();
  }

  String _removeTrailingZeros(String value) {
    if (value.contains('.')) {
      value = value.replaceAll(RegExp(r'0*$'), '');
      value = value.replaceAll(RegExp(r'\.$'), '');
    }
    return value;
  }

  void squared() {
    final number = double.tryParse(_display);
    if (number == null) {
      _display = 'Error';
    } else {
      double result = math.pow(number, 2).toDouble();
      _display = _removeTrailingZeros(result.toString());
    }
    _expression = '($_display)²';
    notifyListeners();
  }

  void squareRoot() {
    final number = double.tryParse(_display);
    if (number == null || number < 0) {
      _display = 'Error';
    } else {
      double result = math.sqrt(number);
      _display = _removeTrailingZeros(result.toString());
    }
    _expression = '√($_display)';
    notifyListeners();
  }

  void reciprocal() {
    final number = double.tryParse(_display);
    if (number == null || number == 0) {
      _display = 'Error';
    } else {
      double result = 1 / number;
      _display = _removeTrailingZeros(result.toString());
    }
    _expression = '1/x';
    notifyListeners();
  }

  void toggleSign() {
    final number = double.tryParse(_display);
    if (number == null) return;
    if (number > 0) {
      _display = '-$_display';
    } else if (number < 0) {
      _display = _display.substring(1);
    }
    _expression = _display;
    notifyListeners();
  }

  void calculate() {
    try {
      double result = _evaluate(_expression);
      _display = _removeTrailingZeros(result.toString());
      _expression = _display;
      _shouldReplace = true;
    } catch (e) {
      _display = 'Error';
      _expression = '';
      _shouldReplace = true;
    }
    notifyListeners();
  }

  double _evaluate(String expression) {
    Parser parser = Parser();
    Expression exp = parser.parse(expression);
    ContextModel cm = ContextModel();
    return exp.evaluate(EvaluationType.REAL, cm);
  }
}