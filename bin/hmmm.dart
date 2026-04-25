// import 'package:hmmm/hmmm.dart' as hm;
// import 'dart:async';
import 'dart:io';

import 'package:hmmm/guessing_game.dart' as game;

void main() {
 List<int> gameHistory = []; 
  while (true) {
    print('|------------Welcome To The Guessing Game ------------|');

    print('Welcome To Our Guessing Game :');
    print('1. Play The Game');
    print('2. Show History');
    print('5. Exit');

    print('Enter You Choice:');
    // String? firstNum = stdin.readLineSync();
    int? choice = int.tryParse(stdin.readLineSync()!);
   
    switch (choice) {
      case (1):
        int numToWin = game.randomNum();
        print('Plese Enter The Value To Find Result Of Your Guess');
        int input = int.parse(stdin.readLineSync()!);
        gameHistory.add(input);
        if (input <= 0) {
          print('Please  Enter The  Valid Whole Number');
        }
        int result = game.compareTheValue(input, numToWin);
        // if (result != 0) {
        while (result != 0) {
          if (result == 0) {
            print('Guess You win the game');
            // return;
          } else if (result == 1) {
            // print('Too Low');
            print('please reenter your value ');
            input = int.parse(stdin.readLineSync()!);
            gameHistory.add(input);
            result = game.compareTheValue(input, numToWin);
          } else {
            print('Too High');
            print('please reenter your value ');
            input = int.parse(stdin.readLineSync()!);
            gameHistory.add(input);
            result = game.compareTheValue(input, numToWin);
          }
        }
        // }

        break;
      case (2):
        
        // game.showHistory(gameHistory);
        if (gameHistory.isEmpty) {
    print('you didnt have any history');
    return;
  }
  for (int i = 0; i < gameHistory.length; i++) {
    print(gameHistory[i]);
  }

        break;
    
      case (5):
        print('Bye Bye');
        return;
      default:
        print('invalid input');
    }
  }
}
