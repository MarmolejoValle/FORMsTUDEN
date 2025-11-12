import 'package:flutter/material.dart';
import 'package:first_app/Student.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  bool programing = true;
  final List<String> students = ['Alumno1', 'Alumno2', 'Alumno3'];
  final List<Student> objectStudent = [];

  TextEditingController _txtName = TextEditingController();

  TextEditingController _txtMatricula = TextEditingController();
  TextEditingController _txtNombre = TextEditingController();

  Widget _getAllStudents() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(
          "Students:",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        ...students.map((n) => Text("- $n")).toList(),
      ],
    );
  }

  Widget _getAllStudentsObj() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(
          "Obj Students:",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        ...objectStudent
            .map((n) => Text("- ${n.name} , ${n.studentId}"))
            .toList(),
      ],
    );
  }

  void _addStudent() {
    final name = _txtName.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("El nombre no puede estar vacío")));
      return;
    }
    setState(() {
      students.add(name);
    });
    _txtName.clear();
  }

  void _addStudentObject() {
    final nombre = _txtNombre.text.trim();
    final matricula = _txtMatricula.text.trim();

    if (nombre.isEmpty || matricula.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Nombre y matrícula son obligatorios")),
      );
      return;
    }
    setState(() {
      objectStudent.add(Student(nombre, matricula));
    });
    _txtNombre.clear();
    _txtMatricula.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: TextField(
                controller: _txtName,
                decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: ElevatedButton(
                onPressed: _addStudent,
                child: Text("anadir estudiante"),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: TextField(
                controller: _txtNombre,
                decoration: InputDecoration(
                  labelText: "Nombre",
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: TextField(
                controller: _txtMatricula,
                decoration: InputDecoration(
                  labelText: "Matricula",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: ElevatedButton(
                onPressed: _addStudentObject,
                child: Text("anadir estudiante"),
              ),
            ),

            SizedBox(height: 15),

            SizedBox(height: 15),

            _getAllStudents(),
            _getAllStudentsObj(),
          ],
        ),
      ),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [],
      ),
    );
  }
}
