import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  final String subject;
  const QuizScreen({super.key, required this.subject});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int? selectedAnswer;
  int correctAnswers = 0;
  bool isCompleted = false;
  bool showFeedback = false;
  bool hasAnswered = false;

  // Quiz data for each subject
  final Map<String, List<Map<String, dynamic>>> quizData = {
    'Maths': [
      {
        'question': 'What is the result of 15 + 27?',
        'options': ['40', '42', '41', '43'],
        'correct': 1
      },
      {
        'question': 'How many degrees are in a right angle?',
        'options': ['90°', '180°', '360°', '45°'],
        'correct': 0
      },
      {
        'question': 'What is the area of a circle with radius 5? (π ≈ 3.14)',
        'options': ['15.7', '78.5', '25', '31.4'],
        'correct': 1
      },
      {
        'question': 'What is 8 × 7?',
        'options': ['54', '56', '58', '60'],
        'correct': 1
      },
      {
        'question': 'What is the smallest prime number?',
        'options': ['0', '1', '2', '3'],
        'correct': 2
      },
      {
        'question': 'What is the value of 3²?',
        'options': ['6', '9', '12', '15'],
        'correct': 1
      },
      {
        'question': 'How many sides does a triangle have?',
        'options': ['2', '3', '4', '5'],
        'correct': 1
      },
      {
        'question': 'What is the perimeter of a square with side 6?',
        'options': ['24', '36', '12', '18'],
        'correct': 0
      },
      {
        'question': 'What is 144 ÷ 12?',
        'options': ['10', '11', '12', '13'],
        'correct': 2
      },
      {
        'question': 'What is the largest number: 0.5, 0.05, 0.55, 0.005?',
        'options': ['0.5', '0.05', '0.55', '0.005'],
        'correct': 2
      },
    ],
    'Social Studies': [
      {
        'question': 'Which is the largest ocean on Earth?',
        'options': ['Atlantic Ocean', 'Arctic Ocean', 'Pacific Ocean', 'Indian Ocean'],
        'correct': 2
      },
      {
        'question': 'How many continents are there on Earth?',
        'options': ['5', '6', '7', '8'],
        'correct': 2
      },
      {
        'question': 'Which country is known as the "Land of the Rising Sun"?',
        'options': ['China', 'India', 'Japan', 'Korea'],
        'correct': 2
      },
      {
        'question': 'What is the capital of France?',
        'options': ['London', 'Berlin', 'Paris', 'Madrid'],
        'correct': 2
      },
      {
        'question': 'Which river is the longest in the world?',
        'options': ['Amazon River', 'Nile River', 'Yangtze River', 'Mississippi River'],
        'correct': 1
      },
      {
        'question': 'What is the smallest country in the world?',
        'options': ['Monaco', 'Vatican City', 'San Marino', 'Liechtenstein'],
        'correct': 1
      },
      {
        'question': 'Which desert is the largest in the world?',
        'options': ['Gobi Desert', 'Sahara Desert', 'Antarctica', 'Arabian Desert'],
        'correct': 2
      },
      {
        'question': 'What is the study of maps called?',
        'options': ['Geography', 'Geology', 'Cartography', 'Topography'],
        'correct': 2
      },
      {
        'question': 'Which country has the largest population in the world?',
        'options': ['India', 'USA', 'China', 'Indonesia'],
        'correct': 2
      },
      {
        'question': 'What are the imaginary lines that run parallel to the equator called?',
        'options': ['Longitude', 'Latitude', 'Meridian', 'Tropic'],
        'correct': 1
      },
    ],
    'Art': [
      {
        'question': 'Which primary color is NOT used in RGB color model?',
        'options': ['Red', 'Blue', 'Green', 'Yellow'],
        'correct': 3
      },
      {
        'question': 'What is the primary medium used for watercolor painting?',
        'options': ['Oil', 'Water', 'Paint', 'Acrylic'],
        'correct': 2
      },
      {
        'question': 'How many primary colors are there in traditional color theory?',
        'options': ['2', '3', '4', '5'],
        'correct': 1
      },
      {
        'question': 'What technique involves creating art by pasting materials onto a surface?',
        'options': ['Sculpture', 'Collage', 'Drawing', 'Printing'],
        'correct': 1
      },
      {
        'question': 'What is a pencil with graphite marked as "2B" known for?',
        'options': ['Hard', 'Soft', 'Medium', 'Very Hard'],
        'correct': 1
      },
      {
        'question': 'Who painted the "Mona Lisa"?',
        'options': ['Van Gogh', 'Picasso', 'Leonardo da Vinci', 'Michelangelo'],
        'correct': 2
      },
      {
        'question': 'What is the study of beautiful objects called?',
        'options': ['Biology', 'Physics', 'Aesthetics', 'Philosophy'],
        'correct': 2
      },
      {
        'question': 'Which shape has no sides?',
        'options': ['Triangle', 'Circle', 'Square', 'Rectangle'],
        'correct': 1
      },
      {
        'question': 'What is the term for creating depth in a 2D artwork?',
        'options': ['Perspective', 'Texture', 'Color', 'Line'],
        'correct': 0
      },
      {
        'question': 'What do you call the space around the main subject in art?',
        'options': ['Foreground', 'Background', 'Negative space', 'Positive space'],
        'correct': 2
      },
    ],
    'Sports': [
      {
        'question': 'How many players are there on a basketball team on the court at once?',
        'options': ['4', '5', '6', '7'],
        'correct': 1
      },
      {
        'question': 'How many innings are in a standard baseball game?',
        'options': ['6', '7', '8', '9'],
        'correct': 3
      },
      {
        'question': 'What is the maximum score a player can get in a single bowling frame?',
        'options': ['20', '30', '40', '50'],
        'correct': 1
      },
      {
        'question': 'What is the length of a marathon race in kilometers?',
        'options': ['38 km', '40 km', '42.195 km', '45 km'],
        'correct': 2
      },
      {
        'question': 'How many players are on each side in volleyball?',
        'options': ['5', '6', '7', '8'],
        'correct': 1
      },
      {
        'question': 'What is the national sport of India?',
        'options': ['Cricket', 'Hockey', 'Football', 'Tennis'],
        'correct': 1
      },
      {
        'question': 'In tennis, how many points is "love" equal to?',
        'options': ['0', '1', '2', '3'],
        'correct': 0
      },
      {
        'question': 'What is the standard height of a basketball hoop?',
        'options': ['9 feet', '10 feet', '11 feet', '12 feet'],
        'correct': 1
      },
      {
        'question': 'How many laps make a mile in a standard swimming pool?',
        'options': ['32', '64', '36', '72'],
        'correct': 3
      },
      {
        'question': 'What is the maximum number of players in a football team on field at once?',
        'options': ['10', '11', '12', '13'],
        'correct': 1
      },
    ],
    'Music': [
      {
        'question': 'How many keys are there on a standard piano?',
        'options': ['84', '88', '92', '96'],
        'correct': 1
      },
      {
        'question': 'What is the smallest interval in Western music?',
        'options': ['Tone', 'Semitone', 'Third', 'Fifth'],
        'correct': 1
      },
      {
        'question': 'How many strings does a standard guitar have?',
        'options': ['4', '5', '6', '7'],
        'correct': 2
      },
      {
        'question': 'What does "forte" mean in music?',
        'options': ['Soft', 'Loud', 'Slow', 'Fast'],
        'correct': 1
      },
      {
        'question': 'What is a group of four singers called?',
        'options': ['Duet', 'Trio', 'Quartet', 'Quintet'],
        'correct': 2
      },
      {
        'question': 'In music, what does "piano" mean?',
        'options': ['Loud', 'Soft', 'Fast', 'Slow'],
        'correct': 1
      },
      {
        'question': 'How many beats are in a whole note?',
        'options': ['2 beats', '3 beats', '4 beats', '1 beat'],
        'correct': 2
      },
      {
        'question': 'What is the study of musical sound called?',
        'options': ['Musicology', 'Acoustics', 'Harmony', 'Melody'],
        'correct': 1
      },
      {
        'question': 'Which instrument has black and white keys?',
        'options': ['Guitar', 'Piano', 'Violin', 'Flute'],
        'correct': 1
      },
      {
        'question': 'What is the symbol at the beginning of a staff that indicates pitch?',
        'options': ['Note', 'Clef', 'Rest', 'Time signature'],
        'correct': 1
      },
    ],
    'Languages': [
      {
        'question': 'How many letters are there in the English alphabet?',
        'options': ['24', '25', '26', '27'],
        'correct': 2
      },
      {
        'question': 'What is the most spoken language in the world?',
        'options': ['English', 'Spanish', 'Mandarin Chinese', 'Hindi'],
        'correct': 2
      },
      {
        'question': 'In English, how many vowels are there?',
        'options': ['4', '5', '6', '7'],
        'correct': 1
      },
      {
        'question': 'What is a group of words that express a complete thought?',
        'options': ['Phrase', 'Sentence', 'Paragraph', 'Word'],
        'correct': 1
      },
      {
        'question': 'What is the most widely spoken language in India?',
        'options': ['English', 'Hindi', 'Bengali', 'Tamil'],
        'correct': 1
      },
      {
        'question': 'What do you call a word that describes a noun?',
        'options': ['Verb', 'Adjective', 'Adverb', 'Pronoun'],
        'correct': 1
      },
      {
        'question': 'Which language uses characters instead of letters?',
        'options': ['English', 'Chinese', 'Arabic', 'Russian'],
        'correct': 1
      },
      {
        'question': 'What is the opposite of "synonym"?',
        'options': ['Antonym', 'Homonym', 'Acronym', 'Initialism'],
        'correct': 0
      },
      {
        'question': 'How many official languages does India have?',
        'options': ['20', '22', '25', '28'],
        'correct': 1
      },
      {
        'question': 'What is a language spoken in Japan called?',
        'options': ['Korean', 'Mandarin', 'Japanese', 'Cantonese'],
        'correct': 2
      },
    ],
  };

  List<Map<String, dynamic>> get questions => quizData[widget.subject] ?? quizData['Maths']!;

  void selectAnswer(int index) {
    if (hasAnswered) return; // Don't allow changing answer after submission
    setState(() {
      selectedAnswer = index;
    });
  }

  void nextQuestion() {
    if (selectedAnswer == null) return;
    
    if (!hasAnswered) {
      // First click: Show feedback
      if (selectedAnswer == questions[currentQuestion]['correct']) {
        correctAnswers++;
      }
      setState(() {
        showFeedback = true;
        hasAnswered = true;
      });
      
      // Auto-move to next question after 1.5 seconds
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) {
          if (currentQuestion < questions.length - 1) {
            setState(() {
              currentQuestion++;
              selectedAnswer = null;
              showFeedback = false;
              hasAnswered = false;
            });
          } else {
            setState(() {
              isCompleted = true;
            });
          }
        }
      });
    }
  }

  void resetQuiz() {
    setState(() {
      currentQuestion = 0;
      selectedAnswer = null;
      correctAnswers = 0;
      isCompleted = false;
      showFeedback = false;
      hasAnswered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isCompleted) {
      return _buildResultsScreen();
    }
    
    final question = questions[currentQuestion];
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      appBar: AppBar(
        title: Text('${widget.subject} Quiz', 
          style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2A2F45))),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2A2F45)),
      ),
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/quiz_bg.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                color: Colors.black.withOpacity(0.15),
              ),
            ),
          ),
          // Content
          SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress bar
              Container(
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: Colors.grey[200],
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: (currentQuestion + 1) / questions.length,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF649FFF), Color(0xFF92C1F0)],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Question ${currentQuestion + 1} of ${questions.length}',
                style: TextStyle(
                  fontSize: isMobile ? 14 : 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 24),
              // Question
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(isMobile ? 20 : 28),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x1A000000),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Text(
                  question['question'] as String,
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Options
              ...List.generate(4, (index) {
                final isSelected = selectedAnswer == index;
                final isCorrect = index == question['correct'];
                Color bgColor = Colors.white;
                Color borderColor = Colors.grey[300]!;
                Color buttonColor = Colors.grey[200]!;
                
                // Only show green/red feedback after clicking Next
                if (showFeedback && isSelected) {
                  if (isCorrect) {
                    bgColor = const Color(0xFF4CAF50).withOpacity(0.1);
                    borderColor = Colors.green;
                    buttonColor = Colors.green;
                  } else {
                    bgColor = const Color(0xFFE91E63).withOpacity(0.1);
                    borderColor = Colors.red;
                    buttonColor = Colors.red;
                  }
                } else if (isSelected && !showFeedback) {
                  // Just highlight in blue when selected (before submission)
                  bgColor = const Color(0xFF4F46E5).withOpacity(0.1);
                  borderColor = const Color(0xFF4F46E5);
                  buttonColor = const Color(0xFF4F46E5);
                }
                
                // Show correct answer in green if feedback is shown and this is the correct answer
                if (showFeedback && !isSelected && isCorrect) {
                  bgColor = const Color(0xFF4CAF50).withOpacity(0.1);
                  borderColor = Colors.green;
                  buttonColor = Colors.green;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: IgnorePointer(
                    ignoring: showFeedback,
                    child: InkWell(
                      onTap: () => selectAnswer(index),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: bgColor,
                          border: Border.all(
                            color: borderColor,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: buttonColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  String.fromCharCode(65 + index), // A, B, C, D
                                  style: TextStyle(
                                    color: isSelected || (showFeedback && isCorrect) || (showFeedback && isSelected) ? Colors.white : Colors.grey[700],
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                question['options'][index],
                                style: TextStyle(
                                  fontSize: isMobile ? 16 : 18,
                                  fontWeight: FontWeight.w600,
                                  color: (isSelected && !showFeedback) || (showFeedback && isCorrect) || (showFeedback && isSelected) 
                                    ? Colors.white 
                                    : const Color(0xFF2A2F45),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 24),
              // Next Button
              ElevatedButton(
                onPressed: selectedAnswer != null && !hasAnswered ? nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: showFeedback 
                    ? (selectedAnswer == questions[currentQuestion]['correct'] ? Colors.green : Colors.red)
                    : const Color(0xFF4F46E5),
                  disabledBackgroundColor: Colors.grey[300],
                  foregroundColor: Colors.white,
                  disabledForegroundColor: Colors.grey[600],
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 32 : 48,
                    vertical: isMobile ? 16 : 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  showFeedback 
                    ? (selectedAnswer == questions[currentQuestion]['correct'] ? '✓ Correct!' : '✗ Incorrect')
                    : (currentQuestion < questions.length - 1 ? 'Next' : 'Submit Quiz'),
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      ],
      ),
    );
  }

  Widget _buildResultsScreen() {
    final totalQuestions = questions.length;
    final wrongAnswers = totalQuestions - correctAnswers;
    final percentage = (correctAnswers / totalQuestions * 100).round();
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;

    String getMessage() {
      if (percentage >= 90) return 'Outstanding!';
      if (percentage >= 70) return 'Great job!';
      if (percentage >= 50) return 'Good effort!';
      return 'Keep practicing!';
    }

    Color getColor() {
      if (percentage >= 90) return Colors.green;
      if (percentage >= 70) return Colors.blue;
      if (percentage >= 50) return Colors.orange;
      return Colors.red;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      appBar: AppBar(
        title: Text('${widget.subject} Quiz Results', 
          style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2A2F45))),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2A2F45)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              // Congratulations message
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [getColor(), getColor().withOpacity(0.7)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: getColor().withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.emoji_events,
                      size: 80,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      getMessage(),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You completed the quiz!',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Score Circle
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: isMobile ? 200 : 250,
                    height: isMobile ? 200 : 250,
                    child: CircularProgressIndicator(
                      value: correctAnswers / totalQuestions,
                      strokeWidth: 20,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(getColor()),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        '$percentage%',
                        style: TextStyle(
                          fontSize: isMobile ? 48 : 64,
                          fontWeight: FontWeight.bold,
                          color: getColor(),
                        ),
                      ),
                      Text(
                        '${correctAnswers}/$totalQuestions',
                        style: TextStyle(
                          fontSize: isMobile ? 20 : 24,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // Statistics
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x1A000000),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildStatCard('Correct Answers', '$correctAnswers', Colors.green),
                    const SizedBox(height: 12),
                    _buildStatCard('Wrong Answers', '$wrongAnswers', Colors.red),
                    const SizedBox(height: 12),
                    _buildStatCard('Total Questions', '$totalQuestions', Colors.blue),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF4F46E5), width: 2),
                        foregroundColor: const Color(0xFF4F46E5),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Back to Subjects',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: resetQuiz,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4F46E5),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Try Again',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2A2F45),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

