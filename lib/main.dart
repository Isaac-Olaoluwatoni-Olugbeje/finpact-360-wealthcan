import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/onboarding_screen.dart';
import 'screens/about_you_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Money Confidence App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        primarySwatch: Colors.teal,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingScreen(),
        '/home': (context) => const AboutYouScreen(),
      },
    );
  }
}

// Remove or comment out the old HomeScreen if not needed
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Home")),
//       body: const Center(
//         child: Text("Welcome to the home screen!"),
//       ),
//     );
//   }
// }


// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Firestore Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(),
//     );
//   }
// }

// class MyHomePage extends StatelessWidget {
//   const MyHomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 5,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text("Firestore CRUD Demo"),
//           bottom: const TabBar(
//             isScrollable: true,
//             tabs: [
//               Tab(text: "Users"),
//               Tab(text: "Courses"),
//               Tab(text: "Lessons"),
//               Tab(text: "Quizzes"),
//               Tab(text: "Progress"),
//             ],
//           ),
//         ),
//         body: const TabBarView(
//           children: [
//             UserForm(),
//             CourseForm(),
//             LessonForm(),
//             QuizForm(),
//             ProgressForm(),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// --- USERS FORM ---
// class UserForm extends StatefulWidget {
//   const UserForm({super.key});

//   @override
//   State<UserForm> createState() => _UserFormState();
// }

// class _UserFormState extends State<UserForm> {
//   final _firstController = TextEditingController();
//   final _lastController = TextEditingController();
//   final _bornController = TextEditingController();

//   final db = FirebaseFirestore.instance;

//   Future<void> _saveUser() async {
//     final data = {
//       "first": _firstController.text,
//       "last": _lastController.text,
//       "born": int.tryParse(_bornController.text),
//     };
//     await db.collection("users").add(data);
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("User added!")),
//     );
//     _firstController.clear();
//     _lastController.clear();
//     _bornController.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _buildForm(
//       children: [
//         TextField(controller: _firstController, decoration: const InputDecoration(labelText: "First Name")),
//         TextField(controller: _lastController, decoration: const InputDecoration(labelText: "Last Name")),
//         TextField(controller: _bornController, decoration: const InputDecoration(labelText: "Year Born"), keyboardType: TextInputType.number),
//         ElevatedButton(onPressed: _saveUser, child: const Text("Save User")),
//         const SizedBox(height: 20),
//         const Text("Users Collection:", style: TextStyle(fontWeight: FontWeight.bold)),
//         StreamBuilder<QuerySnapshot>(
//           stream: db.collection("users").snapshots(),
//           builder: (context, snapshot) {
//             if (snapshot.hasError) return Text("Error: ${snapshot.error}");
//             if (snapshot.connectionState == ConnectionState.waiting) return const CircularProgressIndicator();
//             final docs = snapshot.data!.docs;
//             return ListView.builder(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: docs.length,
//               itemBuilder: (context, index) {
//                 final data = docs[index].data() as Map<String, dynamic>;
//                 return ListTile(
//                   title: Text("${data['first']} ${data['last']}"),
//                   subtitle: Text("Born: ${data['born']}"),
//                 );
//               },
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

// /// --- COURSES FORM ---
// class CourseForm extends StatefulWidget {
//   const CourseForm({super.key});

//   @override
//   State<CourseForm> createState() => _CourseFormState();
// }

// class _CourseFormState extends State<CourseForm> {
//   final _titleController = TextEditingController();
//   final _instructorController = TextEditingController();
//   final _durationController = TextEditingController();

//   final db = FirebaseFirestore.instance;

//   Future<void> _saveCourse() async {
//     final data = {
//       "title": _titleController.text,
//       "instructor": _instructorController.text,
//       "duration": _durationController.text,
//     };
//     await db.collection("courses").add(data);
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Course added!")),
//     );
//     _titleController.clear();
//     _instructorController.clear();
//     _durationController.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _buildForm(
//       children: [
//         TextField(controller: _titleController, decoration: const InputDecoration(labelText: "Course Title")),
//         TextField(controller: _instructorController, decoration: const InputDecoration(labelText: "Instructor")),
//         TextField(controller: _durationController, decoration: const InputDecoration(labelText: "Duration")),
//         ElevatedButton(onPressed: _saveCourse, child: const Text("Save Course")),
//       ],
//     );
//   }
// }

// /// --- LESSONS FORM ---
// class LessonForm extends StatefulWidget {
//   const LessonForm({super.key});

//   @override
//   State<LessonForm> createState() => _LessonFormState();
// }

// class _LessonFormState extends State<LessonForm> {
//   final _courseIdController = TextEditingController();
//   final _titleController = TextEditingController();
//   final _orderController = TextEditingController();

//   final db = FirebaseFirestore.instance;

//   Future<void> _saveLesson() async {
//     final data = {
//       "courseId": _courseIdController.text,
//       "title": _titleController.text,
//       "order": int.tryParse(_orderController.text),
//     };
//     await db.collection("lessons").add(data);
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Lesson added!")),
//     );
//     _courseIdController.clear();
//     _titleController.clear();
//     _orderController.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _buildForm(
//       children: [
//         TextField(controller: _courseIdController, decoration: const InputDecoration(labelText: "Course ID")),
//         TextField(controller: _titleController, decoration: const InputDecoration(labelText: "Lesson Title")),
//         TextField(controller: _orderController, decoration: const InputDecoration(labelText: "Order"), keyboardType: TextInputType.number),
//         ElevatedButton(onPressed: _saveLesson, child: const Text("Save Lesson")),
//       ],
//     );
//   }
// }

// /// --- QUIZZES FORM ---
// class QuizForm extends StatefulWidget {
//   const QuizForm({super.key});

//   @override
//   State<QuizForm> createState() => _QuizFormState();
// }

// class _QuizFormState extends State<QuizForm> {
//   final _lessonIdController = TextEditingController();
//   final _questionController = TextEditingController();
//   final _optionsController = TextEditingController(); // comma separated
//   final _answerController = TextEditingController();

//   final db = FirebaseFirestore.instance;

//   Future<void> _saveQuiz() async {
//     final data = {
//       "lessonId": _lessonIdController.text,
//       "question": _questionController.text,
//       "options": _optionsController.text.split(","),
//       "answer": _answerController.text,
//     };
//     await db.collection("quizzes").add(data);
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Quiz added!")),
//     );
//     _lessonIdController.clear();
//     _questionController.clear();
//     _optionsController.clear();
//     _answerController.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _buildForm(
//       children: [
//         TextField(controller: _lessonIdController, decoration: const InputDecoration(labelText: "Lesson ID")),
//         TextField(controller: _questionController, decoration: const InputDecoration(labelText: "Question")),
//         TextField(controller: _optionsController, decoration: const InputDecoration(labelText: "Options (comma separated)")),
//         TextField(controller: _answerController, decoration: const InputDecoration(labelText: "Answer")),
//         ElevatedButton(onPressed: _saveQuiz, child: const Text("Save Quiz")),
//       ],
//     );
//   }
// }

// /// --- USER PROGRESS FORM ---
// class ProgressForm extends StatefulWidget {
//   const ProgressForm({super.key});

//   @override
//   State<ProgressForm> createState() => _ProgressFormState();
// }

// class _ProgressFormState extends State<ProgressForm> {
//   final _userIdController = TextEditingController();
//   final _courseIdController = TextEditingController();
//   final _progressController = TextEditingController();

//   final db = FirebaseFirestore.instance;

//   Future<void> _saveProgress() async {
//     final data = {
//       "userId": _userIdController.text,
//       "courseId": _courseIdController.text,
//       "progress": double.tryParse(_progressController.text) ?? 0.0,
//       "lastAccessed": DateTime.now(),
//     };
//     await db.collection("userProgress").add(data);
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Progress added!")),
//     );
//     _userIdController.clear();
//     _courseIdController.clear();
//     _progressController.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _buildForm(
//       children: [
//         TextField(controller: _userIdController, decoration: const InputDecoration(labelText: "User ID")),
//         TextField(controller: _courseIdController, decoration: const InputDecoration(labelText: "Course ID")),
//         TextField(controller: _progressController, decoration: const InputDecoration(labelText: "Progress (0-1)"), keyboardType: TextInputType.number),
//         ElevatedButton(onPressed: _saveProgress, child: const Text("Save Progress")),
//       ],
//     );
//   }
// }

// /// --- Reusable Form Wrapper ---
// Widget _buildForm({required List<Widget> children}) {
//   return Padding(
//     padding: const EdgeInsets.all(16),
//     child: ListView(
//       children: children,
//     ),
//   );
// }