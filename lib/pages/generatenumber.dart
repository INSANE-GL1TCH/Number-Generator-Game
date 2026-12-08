import 'package:material_ui/material_ui.dart';
import 'package:numbergame/widgets/number_widgets.dart';
import '../model/number_model.dart';


class GenerateNumber extends StatefulWidget {
  const GenerateNumber({super.key});

  @override
  State<GenerateNumber> createState() => _GenerateNumberState();
}

class _GenerateNumberState extends State<GenerateNumber> {

  NumberModel game = NumberModel();

  @override
  void initState() {
    super.initState();
    game.generateNumber();
  }

  // Check answer
  void answer(int number) {
    setState(() {
      game.checkAnswer(number);
    });
  }

  // Restart game
  void restartGame() {
    setState(() {
      game.playAgain();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber[50],

      appBar: AppBar(
        title: const Text("Number Generator"),
        backgroundColor: Colors.amber,
        centerTitle: true,
      ),

      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                "Choose the Greater Number",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Round: ${game.round} / 10",
                style: const TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 30),

              if (!game.gameOver)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [

                    NumberButton(
                      number: game.number1,
                      onPressed: () {
                        answer(game.number1);
                      },
                    ),

                    NumberButton(
                      number: game.number2,
                      onPressed: () {
                        answer(game.number2);
                      },
                    ),

                  ],
                ),

              const SizedBox(height: 40),

              const Text(
                "Result",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                "Correct: ${game.correct}",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Incorrect: ${game.incorrect}",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.red,
                ),
              ),

              const SizedBox(height: 30),

              if (game.gameOver) ...[

                Text(
                  game.getResult(),
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: game.correct >= 5
                        ? Colors.green
                        : Colors.red,
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: restartGame,
                  child: const Text("Play Again"),
                ),

              ],

            ],
          ),
        ),
      ),
    );
  }
}
