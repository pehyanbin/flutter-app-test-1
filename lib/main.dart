import 'package:flutter/material.dart';

// ============================================
// MAIN ENTRY POINT
// ============================================
void main() {
  runApp(const MyApp());
}

// ============================================
// ROOT APP WIDGET
// ============================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Currency Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const CurrencyConverterScreen(),
    );
  }
}

// ============================================
// CURRENCY CONVERTER SCREEN
// ============================================
class CurrencyConverterScreen extends StatefulWidget {
  const CurrencyConverterScreen({super.key});

  @override
  State<CurrencyConverterScreen> createState() => _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState extends State<CurrencyConverterScreen> {
  // Controller for the amount input field
  final TextEditingController _amountController = TextEditingController();

  // Selected currencies
  String _fromCurrency = 'USD';
  String _toCurrency = 'EUR';

  // Result text
  String _result = '';

  // Available currencies
  final List<String> _currencies = [
    'USD',
    'EUR',
    'GBP',
    'JPY',
    'INR',
    'CAD',
    'AUD',
    'CHF',
    'CNY',
    'MXN',
    'KRW',
    'BRL',
    'SGD',
    'HKD',
    'SEK',
    'NOK',
    'NZD',
    'ZAR',
    'RUB',
    'AED',
  ];

  // Exchange rates relative to USD
  final Map<String, double> _exchangeRates = {
    'USD': 1.0,
    'EUR': 0.85,
    'GBP': 0.73,
    'JPY': 110.0,
    'INR': 83.0,
    'CAD': 1.25,
    'AUD': 1.35,
    'CHF': 0.92,
    'CNY': 7.25,
    'MXN': 17.15,
    'KRW': 1320.0,
    'BRL': 4.97,
    'SGD': 1.34,
    'HKD': 7.82,
    'SEK': 10.42,
    'NOK': 10.58,
    'NZD': 1.48,
    'ZAR': 18.65,
    'RUB': 92.50,
    'AED': 3.67,
  };

  // Currency names
  final Map<String, String> _currencyNames = {
    'USD': 'US Dollar',
    'EUR': 'Euro',
    'GBP': 'British Pound',
    'JPY': 'Japanese Yen',
    'INR': 'Indian Rupee',
    'CAD': 'Canadian Dollar',
    'AUD': 'Australian Dollar',
    'CHF': 'Swiss Franc',
    'CNY': 'Chinese Yuan',
    'MXN': 'Mexican Peso',
    'KRW': 'South Korean Won',
    'BRL': 'Brazilian Real',
    'SGD': 'Singapore Dollar',
    'HKD': 'Hong Kong Dollar',
    'SEK': 'Swedish Krona',
    'NOK': 'Norwegian Krone',
    'NZD': 'New Zealand Dollar',
    'ZAR': 'South African Rand',
    'RUB': 'Russian Ruble',
    'AED': 'UAE Dirham',
  };

  // Currency flags
  final Map<String, String> _currencyFlags = {
    'USD': '🇺🇸',
    'EUR': '🇪🇺',
    'GBP': '🇬🇧',
    'JPY': '🇯🇵',
    'INR': '🇮🇳',
    'CAD': '🇨🇦',
    'AUD': '🇦🇺',
    'CHF': '🇨🇭',
    'CNY': '🇨🇳',
    'MXN': '🇲🇽',
    'KRW': '🇰🇷',
    'BRL': '🇧🇷',
    'SGD': '🇸🇬',
    'HKD': '🇭🇰',
    'SEK': '🇸🇪',
    'NOK': '🇳🇴',
    'NZD': '🇳🇿',
    'ZAR': '🇿🇦',
    'RUB': '🇷🇺',
    'AED': '🇦🇪',
  };

  // ==========================================
  // BUILD METHOD
  // ==========================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Currency Converter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              const SizedBox(height: 25),
              _buildAmountInput(),
              const SizedBox(height: 25),
              _buildCurrencyCard(),
              const SizedBox(height: 25),
              _buildConvertButton(),
              const SizedBox(height: 25),
              _buildResultCard(),
              const SizedBox(height: 15),
              _buildExchangeRateInfo(),
              const SizedBox(height: 20),
              _buildDisclaimer(),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // HEADER
  // ==========================================
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue[700]!, Colors.blue[500]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: const [
          Text(
            '💱',
            style: TextStyle(fontSize: 50),
          ),
          SizedBox(height: 10),
          Text(
            'Convert Your Money',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Fast and easy currency conversion',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // AMOUNT INPUT
  // ==========================================
  Widget _buildAmountInput() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: _amountController,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          labelText: 'Enter Amount',
          hintText: 'e.g., 100.00',
          prefixIcon: const Icon(Icons.attach_money, color: Colors.blue),
          suffixIcon: IconButton(
            icon: const Icon(Icons.clear, color: Colors.grey),
            onPressed: () {
              _amountController.clear();
              setState(() {
                _result = '';
              });
            },
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
        ),
      ),
    );
  }

  // ==========================================
  // CURRENCY CARD
  // ==========================================
  Widget _buildCurrencyCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildCurrencySelector(
            label: 'From',
            value: _fromCurrency,
            icon: Icons.arrow_upward,
            iconColor: Colors.red,
            onChanged: (value) {
              setState(() {
                _fromCurrency = value!;
              });
            },
          ),
          const SizedBox(height: 15),
          _buildSwapButton(),
          const SizedBox(height: 15),
          _buildCurrencySelector(
            label: 'To',
            value: _toCurrency,
            icon: Icons.arrow_downward,
            iconColor: Colors.green,
            onChanged: (value) {
              setState(() {
                _toCurrency = value!;
              });
            },
          ),
        ],
      ),
    );
  }

  // ==========================================
  // CURRENCY SELECTOR
  // ==========================================
  Widget _buildCurrencySelector({
    required String label,
    required String value,
    required IconData icon,
    required Color iconColor,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              underline: const SizedBox(),
              icon: const Icon(Icons.keyboard_arrow_down),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              items: _currencies.map((String currency) {
                return DropdownMenuItem<String>(
                  value: currency,
                  child: Row(
                    children: [
                      Text(
                        _currencyFlags[currency] ?? '💰',
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(width: 10),
                      Text(currency),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          _currencyNames[currency] ?? '',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // SWAP BUTTON
  // ==========================================
  Widget _buildSwapButton() {
    return GestureDetector(
      onTap: _swapCurrencies,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.blue[50],
          shape: BoxShape.circle,
          border: Border.all(color: Colors.blue[200]!),
        ),
        child: Icon(
          Icons.swap_vert,
          color: Colors.blue[700],
          size: 28,
        ),
      ),
    );
  }

  // ==========================================
  // CONVERT BUTTON
  // ==========================================
  Widget _buildConvertButton() {
    return ElevatedButton(
      onPressed: _convertCurrency,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 3,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.currency_exchange, size: 24),
          SizedBox(width: 10),
          Text(
            'CONVERT',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // RESULT CARD
  // ==========================================
  Widget _buildResultCard() {
    bool hasResult = _result.isNotEmpty && !_result.startsWith('⚠️');
    bool hasError = _result.startsWith('⚠️');

    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: hasError
            ? Colors.red[50]
            : hasResult
                ? Colors.green[50]
                : Colors.grey[100],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: hasError
              ? Colors.red[300]!
              : hasResult
                  ? Colors.green[300]!
                  : Colors.grey[300]!,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Icon(
            hasError
                ? Icons.error_outline
                : hasResult
                    ? Icons.check_circle_outline
                    : Icons.calculate_outlined,
            size: 40,
            color: hasError
                ? Colors.red
                : hasResult
                    ? Colors.green[700]
                    : Colors.grey,
          ),
          const SizedBox(height: 15),
          Text(
            _result.isEmpty ? 'Result will appear here' : _result,
            style: TextStyle(
              fontSize: hasResult ? 20 : 16,
              fontWeight: FontWeight.bold,
              color: hasError
                  ? Colors.red[700]
                  : hasResult
                      ? Colors.green[800]
                      : Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ==========================================
  // EXCHANGE RATE INFO
  // ==========================================
  Widget _buildExchangeRateInfo() {
    double fromRate = _exchangeRates[_fromCurrency]!;
    double toRate = _exchangeRates[_toCurrency]!;
    double rate = toRate / fromRate;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.info_outline, color: Colors.blue, size: 20),
          const SizedBox(width: 10),
          Text(
            '1 $_fromCurrency = ${rate.toStringAsFixed(4)} $_toCurrency',
            style: TextStyle(
              fontSize: 14,
              color: Colors.blue[800],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // DISCLAIMER
  // ==========================================
  Widget _buildDisclaimer() {
    return Text(
      'Exchange rates are for demonstration purposes only.\nActual rates may vary.',
      style: TextStyle(
        fontSize: 11,
        color: Colors.grey[500],
        fontStyle: FontStyle.italic,
      ),
      textAlign: TextAlign.center,
    );
  }

  // ==========================================
  // CONVERT CURRENCY
  // ==========================================
  void _convertCurrency() {
    String amountText = _amountController.text.trim();

    if (amountText.isEmpty) {
      setState(() {
        _result = '⚠️ Please enter an amount';
      });
      return;
    }

    double? amount = double.tryParse(amountText);

    if (amount == null) {
      setState(() {
        _result = '⚠️ Please enter a valid number';
      });
      return;
    }

    if (amount < 0) {
      setState(() {
        _result = '⚠️ Amount cannot be negative';
      });
      return;
    }

    if (amount == 0) {
      setState(() {
        _result = '⚠️ Amount cannot be zero';
      });
      return;
    }

    double fromRate = _exchangeRates[_fromCurrency]!;
    double toRate = _exchangeRates[_toCurrency]!;

    double amountInUSD = amount / fromRate;
    double convertedAmount = amountInUSD * toRate;

    String fromFlag = _currencyFlags[_fromCurrency] ?? '💰';
    String toFlag = _currencyFlags[_toCurrency] ?? '💰';

    setState(() {
      _result =
          '$fromFlag ${amount.toStringAsFixed(2)} $_fromCurrency\n=\n$toFlag ${convertedAmount.toStringAsFixed(2)} $_toCurrency';
    });
  }

  // ==========================================
  // SWAP CURRENCIES
  // ==========================================
  void _swapCurrencies() {
    setState(() {
      String temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;

      if (_amountController.text.isNotEmpty &&
          _result.isNotEmpty &&
          !_result.startsWith('⚠️')) {
        _convertCurrency();
      }
    });
  }

  // ==========================================
  // DISPOSE
  // ==========================================
  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }
}