import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF111318),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B7CFF),
          brightness: Brightness.dark,
        ),
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = '0';
  String _expression = '';
  double? _storedValue;
  String? _operator;
  bool _isNewEntry = true;
  bool _hasError = false;

  void _inputDigit(String digit) {
    setState(() {
      if (_hasError || _isNewEntry) {
        _display = digit;
        _isNewEntry = false;
        _hasError = false;
        return;
      }

      if (_display.replaceAll('.', '').length < 12) {
        _display = _display == '0' ? digit : '$_display$digit';
      }
    });
  }

  void _inputDecimal() {
    setState(() {
      if (_hasError || _isNewEntry) {
        _display = '0.';
        _isNewEntry = false;
        _hasError = false;
      } else if (!_display.contains('.')) {
        _display = '$_display.';
      }
    });
  }

  void _chooseOperator(String operator) {
    if (_hasError) return;

    setState(() {
      final currentValue = double.parse(_display);
      if (_storedValue != null && _operator != null && !_isNewEntry) {
        final result = _calculate(_storedValue!, currentValue, _operator!);
        if (result == null) {
          _showError();
          return;
        }
        _display = _formatNumber(result);
      }

      _storedValue = double.parse(_display);
      _operator = operator;
      _expression = '${_formatNumber(_storedValue!)} $operator';
      _isNewEntry = true;
    });
  }

  void _equals() {
    if (_hasError || _storedValue == null || _operator == null) return;

    setState(() {
      final left = _storedValue!;
      final right = double.parse(_display);
      final operator = _operator!;
      final result = _calculate(left, right, operator);
      if (result == null) {
        _showError();
        return;
      }

      _expression =
          '${_formatNumber(left)} $operator ${_formatNumber(right)} =';
      _display = _formatNumber(result);
      _storedValue = null;
      _operator = null;
      _isNewEntry = true;
    });
  }

  double? _calculate(double left, double right, String operator) {
    final result = switch (operator) {
      '+' => left + right,
      '−' => left - right,
      '×' => left * right,
      '÷' => right == 0 ? null : left / right,
      _ => null,
    };
    return result != null && result.isFinite ? result : null;
  }

  String _formatNumber(double value) {
    final formatted = value.toStringAsFixed(8);
    return formatted.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  void _showError() {
    _display = 'Error';
    _expression = '';
    _storedValue = null;
    _operator = null;
    _isNewEntry = true;
    _hasError = true;
  }

  void _clear() {
    setState(() {
      _display = '0';
      _expression = '';
      _storedValue = null;
      _operator = null;
      _isNewEntry = true;
      _hasError = false;
    });
  }

  void _toggleSign() {
    if (_hasError || _display == '0') return;
    setState(() {
      _display = _display.startsWith('-')
          ? _display.substring(1)
          : '-$_display';
    });
  }

  void _percent() {
    if (_hasError) return;
    setState(() {
      _display = _formatNumber(double.parse(_display) / 100);
      _isNewEntry = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isLandscape = constraints.maxWidth > constraints.maxHeight;
            final rowHeight = ((constraints.maxHeight - 32) / 5).clamp(
              40.0,
              76.0,
            );
            final portraitRowHeight = (constraints.maxHeight * 0.12).clamp(
              40.0,
              76.0,
            );

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: isLandscape ? 760 : 480),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    isLandscape
                        ? 8
                        : constraints.maxHeight < 400
                        ? 4
                        : 12,
                    20,
                    isLandscape
                        ? 8
                        : constraints.maxHeight < 400
                        ? 8
                        : 20,
                  ),
                  child: isLandscape
                      ? Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                children: [
                                  _buildHeading(),
                                  Expanded(child: _buildDisplay()),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 3,
                              child: Column(
                                children: _buildKeypadRows(rowHeight),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            _buildHeading(),
                            Expanded(child: _buildDisplay()),
                            ..._buildKeypadRows(portraitRowHeight),
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return const Align(
      alignment: Alignment.centerLeft,
      child: Text(
        'CALCULATOR',
        style: TextStyle(
          color: Color(0xFF8E929D),
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 2,
        ),
      ),
    );
  }

  Widget _buildDisplay() {
    return Align(
      alignment: Alignment.bottomRight,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: constraints.maxHeight < 120 ? 4 : 20,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _expression,
                    style: const TextStyle(
                      color: Color(0xFF8E929D),
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _display,
                    key: const ValueKey('calculator-display'),
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  List<Widget> _buildKeypadRows(double rowHeight) {
    return [
      _buildRow([
        _CalculatorButton(
          label: 'AC',
          style: CalculatorButtonStyle.utility,
          onPressed: _clear,
        ),
        _CalculatorButton(
          label: '+/−',
          style: CalculatorButtonStyle.utility,
          onPressed: _toggleSign,
        ),
        _CalculatorButton(
          label: '%',
          style: CalculatorButtonStyle.utility,
          onPressed: _percent,
        ),
        _CalculatorButton(
          label: '÷',
          style: CalculatorButtonStyle.operator,
          onPressed: () => _chooseOperator('÷'),
        ),
      ], height: rowHeight),
      _buildRow([
        _digitButton('7'),
        _digitButton('8'),
        _digitButton('9'),
        _operatorButton('×'),
      ], height: rowHeight),
      _buildRow([
        _digitButton('4'),
        _digitButton('5'),
        _digitButton('6'),
        _operatorButton('−'),
      ], height: rowHeight),
      _buildRow([
        _digitButton('1'),
        _digitButton('2'),
        _digitButton('3'),
        _operatorButton('+'),
      ], height: rowHeight),
      _buildRow([
        _digitButton('0', flex: 2),
        _CalculatorButton(label: '.', onPressed: _inputDecimal),
        _CalculatorButton(
          label: '=',
          style: CalculatorButtonStyle.equals,
          onPressed: _equals,
        ),
      ], height: rowHeight),
    ];
  }

  Widget _buildRow(List<_CalculatorButton> buttons, {double height = 76}) {
    final bottomSpacing = height >= 64
        ? 12.0
        : height >= 44
        ? 4.0
        : 0.0;
    return SizedBox(
      height: height,
      child: Row(
        children: [
          for (var index = 0; index < buttons.length; index++) ...[
            if (index > 0) const SizedBox(width: 12),
            Expanded(
              flex: buttons[index].flex,
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomSpacing),
                child: FilledButton(
                  key: ValueKey('button-${buttons[index].label}'),
                  style: FilledButton.styleFrom(
                    backgroundColor: switch (buttons[index].style) {
                      CalculatorButtonStyle.utility => const Color(0xFF343740),
                      CalculatorButtonStyle.operator => const Color(0xFF292C35),
                      CalculatorButtonStyle.equals => const Color(0xFF8B7CFF),
                      CalculatorButtonStyle.number => const Color(0xFF1D2027),
                    },
                    foregroundColor:
                        buttons[index].style == CalculatorButtonStyle.equals
                        ? Colors.white
                        : const Color(0xFFF4F4F6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  onPressed: buttons[index].onPressed,
                  child: Text(
                    buttons[index].label,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  _CalculatorButton _digitButton(String digit, {int flex = 1}) {
    return _CalculatorButton(
      label: digit,
      flex: flex,
      onPressed: () => _inputDigit(digit),
    );
  }

  _CalculatorButton _operatorButton(String operator) {
    return _CalculatorButton(
      label: operator,
      style: CalculatorButtonStyle.operator,
      onPressed: () => _chooseOperator(operator),
    );
  }
}

enum CalculatorButtonStyle { number, utility, operator, equals }

class _CalculatorButton {
  const _CalculatorButton({
    required this.label,
    required this.onPressed,
    this.style = CalculatorButtonStyle.number,
    this.flex = 1,
  });

  final String label;
  final VoidCallback onPressed;
  final CalculatorButtonStyle style;
  final int flex;
}
