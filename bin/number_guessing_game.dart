import 'dart:io';
import 'dart:math';

void main() {
  print('\n=====================================');
  print('       NUMBER GUESSING GAME');
  print('=====================================');
  
  bool playAgain = true;
  
  while (playAgain) {
    startGame();
    
    print('\n-------------------------------------');
    stdout.write('Do you want to play again? (yes/no): ');
    String? answer = stdin.readLineSync();
    
    if (answer == 'no') {
      playAgain = false;
      print('\nThanks for playing! Goodbye!');
      print('=====================================\n');
    } else {
      print('\nOkay! Let us play again!\n');
    }
  }
}

void startGame() {
  Random random = Random();
  int secretNumber = random.nextInt(100) + 1;
  int attempts = 0;
  bool isCorrect = false;
  bool hintTaken = false;
  
  print('\nI have selected a number between 1 to 100');
  print('You have to guess it. Type "hint" for help.\n');
  
  while (isCorrect == false) {
    stdout.write('Enter your guess: ');
    String? input = stdin.readLineSync();
    
    // Hint system
    if (input == 'hint') {
      if (hintTaken == false) {
        print('\n--- HINT ---');
        if (secretNumber % 2 == 0) {
          print('The number is EVEN');
        } else {
          print('The number is ODD');
        }
        
        if (secretNumber > 50) {
          print('The number is greater than 50');
        } else {
          print('The number is less than or equal to 50');
        }
        print('------------\n');
        hintTaken = true;
      } else {
        print('You already took the hint!\n');
      }
      continue;
    }
    
    // Input validation
    int? guess;
    try {
      guess = int.parse(input!);
    } catch(e) {
      print('Please enter a valid number or type "hint"!\n');
      continue;
    }
    
    // Range check
    if (guess < 1 || guess > 100) {
      print('Please enter a number between 1 to 100!\n');
      continue;
    }
    
    attempts++;
    
    // Check the guess
    if (guess == secretNumber) {
      print('\n🎉🎉🎉 CORRECT! 🎉🎉🎉');
      print('You took $attempts attempts!');
      if (hintTaken == true) {
        print('(You used a hint)');
      }
      isCorrect = true;
    }
    else if (guess < secretNumber) {
      print('Too low! Try a bigger number\n');
    }
    else {
      print('Too high! Try a smaller number\n');
    }
  }
}