import 'package:flutter/material.dart';
import 'db_helper.dart';

void main(){
  runApp(StudentDatabaseApp());
}
class StudentDatabaseApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Database',
      home: StudentScreen(),
    );
  }
}
class StudentScreen extends StatefulWidget {
  @override
  _StudentScreenState createState() => _StudentScreenState();
}
class _StudentScreenState extends State<StudentScreen> {
  final dbHelper = DBHelper();
  final nameController = TextEditingController();
  final courseController = TextEditingController();
  final yearController = TextEditingController();
  final phoneController = TextEditingController();

  void saveStudent() async {
    await dbHelper.insertStudent({
      "Name": nameController.text,
      "Course": courseController.text,
      "Year": int.tryParse(yearController.text) ?? 1,
      "PhoneNumber": phoneController.text,
    });
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register Student")),
      body: Column(
        children: [
          TextField(controller: nameController, decoration: InputDecoration(labelText: "Name")),
          TextField(controller: courseController, decoration: InputDecoration(labelText: "'Course")),
          TextField(controller: yearController, decoration: InputDecoration(labelText: "Year")),
          TextField(controller: phoneController, decoration: InputDecoration(labelText: "Phone Number")),
          ElevatedButton(onPressed: saveStudent, child: Text("Save Student")),
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: dbHelper.getStudents(),
              builder: (context, snapshot) {
                if(snapshot.hasData){
                  return ListView(
                    children: snapshot.data!.map((s) =>
                        ListTile(title: Text(s['Name']), subtitle: Text("${s['Course']} - Year ${s['Year']}"))).toList(),
                  );
                }
                return Center(child:CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}