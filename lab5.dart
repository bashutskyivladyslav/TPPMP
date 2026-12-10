import 'package:flutter/material.dart';

void main() {
  runApp(const TasksApp());
}

class TasksApp extends StatelessWidget {
  const TasksApp({super.key});

  @override
  Widget build(BuildContext context) {
    final runner = TasksRunner();
    final report = runner.runAll();

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter Tasks')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Text(report, style: const TextStyle(fontSize: 15)),
        ),
      ),
    );
  }
}

class TasksRunner {
  // Task 1
  int factorial(int n) {
    if (n < 0) return 0;
    int result = 1;
    for (int step = 2; step <= n; step++) {
      result = result * step;
    }
    return result;
  }

  // Task 2
  List<int> sortList(List<int> input, {String mode = 'bubble'}) {
    final list = List<int>.from(input);
    final len = list.length;

    if (mode == 'selection') {
      for (int i = 0; i < len - 1; i++) {
        int minIndex = i;
        for (int j = i + 1; j < len; j++) {
          if (list[j] < list[minIndex]) {
            minIndex = j;
          }
        }
        int temp = list[i];
        list[i] = list[minIndex];
        list[minIndex] = temp;
      }
    } else {
      for (int i = 0; i < len - 1; i++) {
        for (int j = 0; j < len - 1 - i; j++) {
          if (list[j] > list[j + 1]) {
            int temp = list[j];
            list[j] = list[j + 1];
            list[j + 1] = temp;
          }
        }
      }
    }
    return list;
  }

  // Task 3
  String analyzeChar(String text) {
    if (text.isEmpty) return 'Empty input';
    final ch = text[0];

    bool isDigit = RegExp(r'^[0-9]$').hasMatch(ch);
    bool isEnglish = RegExp(r'^[A-Za-z]$').hasMatch(ch);
    bool isUkrainian = RegExp(r'^[А-Яа-яІіЇїЄєҐґ]$').hasMatch(ch);
    bool isLetter = isEnglish || isUkrainian;

    String alphabet = isEnglish
        ? 'English'
        : (isUkrainian ? 'Ukrainian' : 'other/non-letter');

    String letterCase;
    if (!isLetter) {
      letterCase = 'n/a';
    } else if (ch == ch.toUpperCase() && ch != ch.toLowerCase()) {
      letterCase = 'upper';
    } else {
      letterCase = 'lower';
    }

    final output =
        'Char "$ch": letter=$isLetter, digit=$isDigit, '
        'alphabet=$alphabet, case=$letterCase';
    debugPrint(output);
    return output;
  }

  // Task 4
  Map<String, int> countChars(String text) {
    final map = <String, int>{};
    for (int i = 0; i < text.length; i++) {
      final ch = text[i];
      map[ch] = (map[ch] ?? 0) + 1;
    }
    return map;
  }

  // Task 5
  int powerInt(int base, int exp) {
    int result = 1;
    for (int i = 0; i < exp; i++) {
      result = result * base;
    }
    return result;
  }

  int calc(int a, int b, int Function(int, int) op) {
    return op(a, b);
  }

  int Function(int, int) pickOp(int choice) {
    switch (choice) {
      case 1:
        return (int a, int b) => a + b;
      case 2:
        return (int a, int b) => a - b;
      case 3:
        return (int a, int b) => a * b;
      case 4:
        return (int a, int b) => b != 0 ? a % b : 0;
      case 5:
        return (int a, int b) => powerInt(a, b);
      default:
        return (int a, int b) => a + b;
    }
  }

  // Task 6
  List<double>? largestCircleForPoint(
    List<List<double>> circles,
    List<double> point,
  ) {
    List<double>? bestCircle;
    double maxRadius = -1;

    for (int i = 0; i < circles.length; i++) {
      final circle = circles[i];
      final dx = point[0] - circle[0];
      final dy = point[1] - circle[1];
      final radius = circle[2];

      if (dx * dx + dy * dy <= radius * radius) {
        if (radius > maxRadius) {
          maxRadius = radius;
          bestCircle = circle;
        }
      }
    }
    return bestCircle;
  }

  String runAll() {
    final fact = factorial(5);
    final sortBubble = sortList([5, 1, 4, 2]);
    final sortSelect = sortList([5, 1, 4, 2], mode: 'selection');
    final charInfo = analyzeChar('Щ');
    final charMap = countChars('абабагаламага');

    int a = 2;
    int b = 3;
    final resAdd = calc(a, b, pickOp(1));
    final resSub = calc(a, b, pickOp(2));
    final resMul = calc(a, b, pickOp(3));
    final resMod = calc(10, 3, pickOp(4));
    final resPow = calc(a, b, pickOp(5));

    final circle = largestCircleForPoint([
      [0, 0, 5],
      [0, 0, 12],
      [10, 10, 2],
    ], [1, 1]);

    return [
      '1. Factorial 5: $fact',
      '2. Bubble: $sortBubble | Selection: $sortSelect',
      '3. $charInfo',
      '4. Map: $charMap',
      '5. Calc (2 and 3): +=$resAdd, -=$resSub, *=$resMul, '
          '10%3=$resMod, 2^3=$resPow',
      '6. Largest circle [x, y, r]: $circle',
    ].join('\n\n');
  }
}