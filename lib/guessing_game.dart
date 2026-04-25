import 'dart:math';

List<int> history = [];

int randomNumber = 0;
int randomNum() {
  var random = Random();

  int randomInt = random.nextInt(10000);
  randomNumber = randomInt;
  return randomInt;
}

int compareTheValue(int inputValue, numberToWin) {
  if (numberToWin > inputValue) {
    print('Too Low');
    return 1;
  } else if (numberToWin < inputValue) {
    print('Too High');
    return 2;
  } else {
    print('You Won The Game, Congratulation!!!!!!');
    return 0;
  }
}

void saveHistory(int num) {
  history.add(num);
}

void showHistory(List <int> history) {
  if (history.isEmpty) {
    print('you didnt have any history');
    return;
  }
  for (int i = 0; i < history.length; i++) {
    print(history[i]);
  }
}
