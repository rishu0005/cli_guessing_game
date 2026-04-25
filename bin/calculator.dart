// import 'package:hmmm/hmmm.dart' as hm;
import 'dart:io';
void main() {
  while (true) {
    print('|------------To Do System------------|');

    print('Welcome To Our To Do System:');
    int firstNum = int.parse(stdin.readLineSync()!);
    print('Enter second number:');
    int secNum = int.parse(stdin.readLineSync()!);

    print('Please select one of the  operator  [ + , - , * , / ]');
    String operator = (stdin.readLineSync()!);

    switch (operator) {
      case ('+'):
        print('you result ${firstNum + secNum}');
        break;
      case ('-'):
        print('you result ${firstNum - secNum}');
        break;
      case ('*'):
        print('you result ${firstNum * secNum}');
        break;
      case ('/'):
        print('you result ${firstNum / secNum}');
        break;
      default:
        print('invalid input');
        return;
    }
    // print('your Number $firstNum and $secNum');
    return;
  }
}
