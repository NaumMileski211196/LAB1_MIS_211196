import 'package:flutter/material.dart';
import 'package:untitled/widgets/cardExam.dart';
import '../models/exam_model.dart';


class GridExam extends StatefulWidget{
  final List<Exam> exam;

  const GridExam({super.key,required this.exam});

  @override
  State<StatefulWidget> createState()=>_GridExamState();

}

class _GridExamState extends State<GridExam> {

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
          childAspectRatio: 100/250
      ),
      itemCount: widget.exam.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return CardExam(exam: widget.exam[index]);
      },
    );
  }
}