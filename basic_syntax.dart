// Basic Dart syntax for Flutter beginners.
// Run this file with: dart basic_syntax.dart

import 'dart:io';

void main() {
  // 1. Comments
  // This is a single-line comment.
  /*
   * This is a multi-line comment.
   */

  // 2. Variable declarations
  String name = 'Rahim'; // Text
  int age = 20; // Whole number
  double height = 5.8; // Decimal number
  bool isStudent = true; // true or false

  // final: value can be set once at runtime.
  final String country = 'Bangladesh';

  // const: value must be known when the program is compiled.
  const String appName = 'My First Flutter App';

  // var: Dart decides the type automatically.
  var city = 'Dhaka';

  // String interpolation: use $variable or ${expression}.
  print('Name: $name');
  print('Age: $age');
  print('Next year age: ${age + 1}');
  print('Country: $country');
  print('App name: $appName');
  print('City: $city');
  print('Height: $height');
  print('Is student: $isStudent');

  // 3. Printing
  print('Hello, Flutter!');
  print('The answer is ${10 + 5}');

  // 4. Reading input (scan)
  // In a Dart console app, readLineSync() reads user input.
  // In a Flutter mobile app, use a TextField and controller instead.
  stdout.write('Enter your name: ');
  String? enteredName = stdin.readLineSync();
  print('Welcome, ${enteredName ?? 'Guest'}!');

  stdout.write('Enter your age: ');
  String? ageText = stdin.readLineSync();
  int? enteredAge = int.tryParse(ageText ?? '');

  if (enteredAge != null) {
    print('You entered age: $enteredAge');
  } else {
    print('Invalid age. Please enter a whole number.');
  }

  // 5. Arithmetic operators
  int a = 10;
  int b = 3;
  print('a + b = ${a + b}');
  print('a - b = ${a - b}');
  print('a * b = ${a * b}');
  print('a / b = ${a / b}'); // Division gives a double.
  print('a ~/ b = ${a ~/ b}'); // Integer division.
  print('a % b = ${a % b}'); // Remainder.

  // 6. Comparison and logical operators
  print('a > b: ${a > b}');
  print('a == b: ${a == b}');
  print('a != b: ${a != b}');
  print('a > 5 && b < 5: ${a > 5 && b < 5}');
  print('a < 5 || b < 5: ${a < 5 || b < 5}');

  // 7. if / else
  if (age >= 18) {
    print('You are an adult.');
  } else {
    print('You are a child or teenager.');
  }

  // 8. Lists (ordered collection)
  List<String> fruits = ['Apple', 'Banana', 'Mango'];
  print('First fruit: ${fruits[0]}');
  print('All fruits: $fruits');
  fruits.add('Orange');
  print('After add: $fruits');

  // 9. Maps (key-value pairs)
  Map<String, dynamic> student = {
    'name': 'Rahim',
    'age': 20,
    'isStudent': true,
  };
  print('Student name: ${student['name']}');
  print('Student data: $student');

  // 10. Loops
  for (int i = 1; i <= 3; i++) {
    print('For loop: $i');
  }

  for (String fruit in fruits) {
    print('Fruit: $fruit');
  }

  int count = 1;
  while (count <= 3) {
    print('While loop: $count');
    count++;
  }

  // 11. Functions
  int result = add(5, 7);
  print('5 + 7 = $result');
  print(greet('Flutter'));

  // 12. Nullable values
  // ? means the value may be null.
  String? optionalName;
  print('Optional name: $optionalName');

  // ?? gives a default value if the left side is null.
  String displayName = optionalName ?? 'No name';
  print('Display name with fallback: $displayName');

  optionalName = 'Dart';
  print('Optional name after assignment: $optionalName');

  // Dart now knows optionalName is not null.
  displayName = optionalName;
  print('Display name after assignment: $displayName');
}

// A function that returns an int.
int add(int first, int second) {
  return first + second;
}

// A function with an expression body.
String greet(String language) => 'Welcome to $language!';
