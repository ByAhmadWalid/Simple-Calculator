import 'dart:io';

class Calculator {
  // Using a Map collection to link operators to their operation type
  final Map<String, String> operations = {
    '+': 'Addition',
    '-': 'Subtraction',
    '*': 'Multiplication',
    '/': 'Division'
  };

  // Function to perform the calculation
  double? calculate(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '*':
        return a * b;
      case '/':
        if (b == 0) throw Exception('Cannot divide by zero!');
        return a / b;
      default:
        throw Exception('Invalid operator!');
    }
  }

  // Function to check if the numbers are within two-digit range
  bool isTwoDigit(double number) => number.abs() <= 99;
}

void main() async {
  // Demonstrating Futures & async/await
  await Future.delayed(Duration(milliseconds: 300));
  print('=== Simple Dart Calculator ===');

  Calculator calc = Calculator();

  try {
    stdout.write('Enter your calculation (example: 7 + 5): ');
    String? input = stdin.readLineSync();

    // NULL SAFETY: handle null input
    if (input == null || input.isEmpty) {
      print('No input provided!');
      return;
    }

    // Split input into parts (e.g., "7 + 5" → ["7", "+", "5"])
    List<String> parts = input.split(' ');

    // CONTROL STRUCTURES
    if (parts.length != 3) {
      print('Invalid format! Use: number operator number');
      return;
    }

    // VARIABLES & DATA TYPES
    double num1 = double.parse(parts[0]);
    String op = parts[1];
    double num2 = double.parse(parts[2]);

    // Null-aware operator example
    op = op ?? '+';

    // Check two-digit limit
    if (!calc.isTwoDigit(num1) || !calc.isTwoDigit(num2)) {
      print('Error: Only two-digit numbers are allowed!');
      return;
    }

    // Call the calculate function
    double? result = calc.calculate(num1, num2, op);

    // SPREAD OPERATOR example: adding result to a list of past results
    List<double> results = [result!];
    List<double> previousResults = [10.0, 20.0];
    List<double> allResults = [...previousResults, ...results];

    print('Result: $num1 $op $num2 = $result');
    print('All Results (with spread operator): $allResults');

  } on FormatException {
    print('Invalid number format! Please enter valid digits.');
  } catch (e) {
    // EXCEPTION HANDLING
    print('Error: $e');
  } finally {
    print('Calculation complete.');
  }

}
