# -
فهم الدروس و جميع الاشياء في الكتاب
import 'package:flutter/material.dart';

void main() {
  runApp(EducationApp());
}

class EducationApp extends StatelessWidget {
  const EducationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "منصة الطالب",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<String> stages = const [
    "الابتدائي",
    "المتوسط",
    "الثانوي",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("منصة الطالب"),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: stages.length,

        itemBuilder: (context, index) {

          return Card(
            child: ListTile(

              title: Text(
                stages[index],
                style: const TextStyle(
                  fontSize: 22,
                ),
              ),

              trailing: const Icon(
                Icons.arrow_forward,
              ),

              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GradesPage(
                      stage: stages[index],
                    ),
                  ),
                );

              },
            ),
          );
        },
      ),
    );
  }
}


class GradesPage extends StatelessWidget {

  final String stage;

  const GradesPage({
    super.key,
    required this.stage,
  });


  @override
  Widget build(BuildContext context) {

    List<String> grades = [];

    if(stage == "الابتدائي"){
      grades = [
        "أول ابتدائي",
        "ثاني ابتدائي",
        "ثالث ابتدائي",
        "رابع ابتدائي",
        "خامس ابتدائي",
        "سادس ابتدائي",
      ];
    }

    if(stage == "المتوسط"){
      grades = [
        "أول متوسط",
        "ثاني متوسط",
        "ثالث متوسط",
      ];
    }

    if(stage == "الثانوي"){
      grades = [
        "أول ثانوي",
        "ثاني ثانوي",
        "ثالث ثانوي",
      ];
    }


    return Scaffold(

      appBar: AppBar(
        title: Text(stage),
      ),

      body: ListView.builder(

        itemCount: grades.length,

        itemBuilder: (context,index){

          return ListTile(

            title: Text(
              grades[index],
              style: const TextStyle(
                fontSize: 20,
              ),
            ),

            trailing: const Icon(
              Icons.arrow_forward_ios,
            ),

            onTap: (){

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context)=> SubjectsPage(
                    grade: grades[index],
                  ),
                ),
              );

            },
          );

        },
      ),
    );
  }
}



class SubjectsPage extends StatelessWidget {

  final String grade;

  const SubjectsPage({
    super.key,
    required this.grade,
  });


  @override
  Widget build(BuildContext context) {

    List<String> subjects = [

      "رياضيات",
      "علوم",
      "لغتي",
      "اللغة الإنجليزية",
      "اختبارات",

    ];


    return Scaffold(

      appBar: AppBar(
        title: Text(grade),
      ),


      body: ListView.builder(

        itemCount: subjects.length,

        itemBuilder:(context,index){

          return Card(

            child: ListTile(

              title: Text(
                subjects[index],
              ),

              leading: const Icon(
                Icons.menu_book,
              ),

              onTap: (){

                // هنا لاحقاً نضيف الكتب والحلول

              },

            ),

          );

        },

      ),

    );

  }
}
