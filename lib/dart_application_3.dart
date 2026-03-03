import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print('\n МЕНЮ ');
    print('1 - Арифметические операции');
    print('2 - Операции сравнения');
    print('3 - Логические операции');
    print('4 - Все операции');
    print('0 - Выход');
    stdout.write('Выберите пункт: ');
    
    String choice = stdin.readLineSync() ?? '';
    
    switch (choice) {
      case '1':
        arithmetic();
        break;
      case '2':
        comparison();
        break;
      case '3':
        logical();
        break;
      case '4':
        all();
        break;
      case '0':
        print('До свидания!');
        return;
      default:
        print('Ошибка! Введите 0-4');
    }
  }
}

void arithmetic() {
  print('\n АРИФМЕТИКА ');
  int a = 15;
  int b = 4;
  
  print('$a + $b = ${a + b}');
  print('$a - $b = ${a - b}');
  print('$a * $b = ${a * b}');
  print('$a / $b = ${a / b}');
  print('$a ~/ $b = ${a ~/ b}');
  print('$a % $b = ${a % b}');
  print('$a ^ $b = ${pow(a, b)}');
}

void comparison() {
  print('\n СРАВНЕНИЕ ');
  int x = 15;
  int y = 4;
  int z = 15;
  
  print('$x == $y = ${x == y}');
  print('$x != $y = ${x != y}');
  print('$x > $y  = ${x > y}');
  print('$x < $y  = ${x < y}');
  print('$x >= $y = ${x >= y}');
  print('$x <= $y = ${x <= y}');
  print('$x == $z = ${x == z}');
  
  if (x > y) print('$x > $y -> true');
}

void logical() {
  print('\n ЛОГИКА ');
  int num1 = 15;
  int num2 = 4;
  
  bool cond1 = num1 > 10;     // true
  bool cond2 = num2 < 5;      // true
  bool cond3 = num1 % 2 == 0; // false
  bool cond4 = num2 % 2 == 0; // true
  
  print('$num1 > 10  = $cond1');
  print('$num2 < 5   = $cond2');
  print('$num1 четное = $cond3');
  print('$num2 четное = $cond4');
  print('---');
  print('AND: ${cond1} && ${cond2} = ${cond1 && cond2}');
  print('AND: ${cond1} && ${cond3} = ${cond1 && cond3}');
  print('OR:  ${cond1} || ${cond3} = ${cond1 || cond3}');
  print('OR:  ${cond3} || ${cond4} = ${cond3 || cond4}');
  print('NOT: !${cond1} = ${!cond1}');
  print('NOT: !${cond3} = ${!cond3}');
  print('${cond1} && !${cond3} = ${cond1 && !cond3}');
  print('($cond1 || $cond2) && $cond4 = ${(cond1 || cond2) && cond4}');
}

void all() {
  print('\n ВСЕ ОПЕРАЦИИ ');
  arithmetic();
  comparison();
  logical();
}