import 'dart:io';


void main() {
 
  List<Map<String, dynamic>> quiz = [
    {
      "question": "Which language is used to develop Flutter apps?",
      "options": ["1. Java", "2. C++", "3. C", "4. Dart","5. Python"],
      "answer": 4
    },
  
    {
      "question": "What is the type of a variable that can hold any type of value in Dart?",
      "options": ["1. String", "2.Dynamic ", "3. Integer", "4. Float","5.Double"],
      "answer": 2
    },
    {
      "question": "What is the keyword used to declare a constant variable in Dart?",
      "options": ["1. Const", "2. String", "3. Await", "4. Async","5. Future"],
      "answer": 1
    },
    {
      "question": "What is the term for a function that returns a Future in Dart?",
      "options" : ["1. Const", "2. String", "3. Await", "4. Async","5. Future"],
      "answer":4
    }
  ];

  int score = 0;

  for (int i = 0; i < quiz.length; i++) {
    var q = quiz[i];
    print("Question${i + 1}: ${q["question"]}");
    print(q["options"]);

    stdout.write("Enter your answer (1-${q["options"].length}): ");
    int? answer = int.tryParse(stdin.readLineSync()!);

    if (answer == q["answer"]) {
      print(" Correct!\n");
      score++;
    } else {
      print(" Wrong! \n");
    }
  }
  print("Your Score: $score out of four");
}