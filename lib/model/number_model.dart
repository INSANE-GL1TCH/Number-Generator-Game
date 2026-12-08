
import 'dart:math';

class NumberModel {
  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 1;

  bool gameOver = false;

  Random random = Random();

  // Generate two different numbers
  void generateNumber() {
    number1 = random.nextInt(100) + 1;

    do {
      number2 = random.nextInt(100) + 1;
    } while (number1 == number2);
  }

  // Check answer
  void checkAnswer(int selectedNumber) {
    if (gameOver) return;

    if (selectedNumber == max(number1, number2)) {
      correct++;
    } else {
      incorrect++;
    }

    if (round == 10) {
      gameOver = true;
    } else {
      round++;
      generateNumber();
    }
  }

  // Check game result
  String getResult() {
    if (correct >= 5) {
      return "You Won!";
    } else {
      return "You Lost!";
    }
  }

  // Restart game
  void playAgain() {
    correct = 0;
    incorrect = 0;
    round = 1;
    gameOver = false;

    generateNumber();
  }
}
