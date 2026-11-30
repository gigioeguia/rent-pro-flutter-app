abstract class CurrencyService {
  static String _symbol = '\$';
  static String get symbol => _symbol;

  static void updateSymbol(String newSymbol) {
    _symbol = newSymbol;
  }
}
