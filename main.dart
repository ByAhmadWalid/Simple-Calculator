import 'dart:io';

class Calculator {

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
}

void main() async {
  //Demonstrating Futures & async/await
  await Future.delayed(Duration(milliseconds: 300));

  print(' Simple Dart Calculator ');
  print('Type "x" anytime to quit.\n');

bool x = true;
  while (x) {
    Calculator calc = Calculator();

    stdout.write('Enter your first number (or x to quit): ');
    String? num1Input = stdin.readLineSync();
    x = false;
    if (num1Input?.toLowerCase() == 'x') {
      print('Exiting calculator.');
      return;
    }

    stdout.write('Enter your second number (or x to quit): ');
    String? num2Input = stdin.readLineSync();
    if (num2Input?.toLowerCase() == 'x') {
      print('Exiting calculator.');
      return;
    }

    stdout.write('Enter operator (or x to quit): ');
    String? opInput = stdin.readLineSync();
    if (opInput?.toLowerCase() == 'x') {
      print('Exiting calculator.');
      return;
    }


    // NULL SAFETY: handle null or empty input for all parts
    if (num1Input == null || num1Input.isEmpty ||
        opInput == null || opInput.isEmpty ||
        num2Input == null || num2Input.isEmpty) {
        print('Invalid input! Please provide all number and operator.');

        continue;
    }

    // VARIABLES & DATA TYPES: Parse string inputs to doubles
    double parsedNum1 = double.parse(num1Input);
    double parsedNum2 = double.parse(num2Input);
    String operator = opInput;


    // Call the calculate function
    double? result = calc.calculate(parsedNum1, parsedNum2, operator);
    print('Result: $parsedNum1 $operator $parsedNum2 = $result');
  }
}
