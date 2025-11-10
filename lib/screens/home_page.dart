import 'package:flutter/material.dart';
import 'package:untitled/widgets/grid.dart';
import '../models/exam_model.dart';

class HomePage extends StatefulWidget{

    const HomePage ({super.key});

    @override
    State<StatefulWidget> createState()=> _HomePageState();

}
class _HomePageState extends State<HomePage>{

  List<Exam> get getExams{
    final listExams =[
      Exam(
        subject_name: 'Introduction to Data Science',
        dateTime: DateTime(2025, 11, 15, 9, 0),
        rooms: ['L138', 'L215'],
      ),
      Exam(
        subject_name: 'Databases',
        dateTime: DateTime(2025, 11, 16, 11, 0),
        rooms: ['L138', 'L215'],
      ),
      Exam(
        subject_name: 'Operating Systems',
        dateTime: DateTime(2025, 11, 17, 11, 0),
        rooms: ['L138', 'L215'],
      ),
      Exam(
        subject_name: 'Object Oriented Proggramming',
        dateTime: DateTime(2025, 11, 13, 8, 0),
        rooms: ['L138', 'L215'],
      ),
      Exam(
        subject_name: 'Computer Networking',
        dateTime: DateTime(2025, 11, 21, 9, 0),
        rooms: ['L138', 'L215'],
      ),
      Exam(
        subject_name: 'Introduction to Programming',
        dateTime: DateTime(2025, 11, 18, 9, 0),
        rooms: ['L138', 'L215'],
      ),
      Exam(
        subject_name: 'Business and management',
        dateTime: DateTime(2025, 11, 7, 9, 0),
        rooms: ['L138', 'L215'],
      ),
      Exam(
        subject_name: 'Calculus 1',
        dateTime: DateTime(2025, 11, 11, 12, 0),
        rooms: ['L138', 'L215'],
      ),
      Exam(
        subject_name: 'Calculus 2',
        dateTime: DateTime(2025, 11, 5, 13, 0),
        rooms: ['L138', 'L215'],
      ),
      Exam(
        subject_name: 'Statistics',
        dateTime: DateTime(2025, 11, 14, 11, 0),
        rooms: ['L138', 'L215'],
      ),
    ];
    listExams.sort((a,b)=>a.dateTime.compareTo(b.dateTime));
    return listExams;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade400,
        centerTitle: true,
        title: Text(
          "Распоред за испити - 211196",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 20,
          ),
        ),
      ),
      backgroundColor: Colors.green.shade300,
      body: Padding(
        padding: EdgeInsets.all(12),
        child: GridExam(exam:getExams),
      ),
      bottomNavigationBar: Container(
        color: Colors.blue.shade400,
        padding:EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.list_alt,color: Colors.black,size: 25),

            Text(
              "Вкупно испити: ${getExams.length}",
              style: TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }


}