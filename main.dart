import 'package:flutter/material.dart'; 
 
void main() { 
  runApp(MyApp()); 
} 
 
class MyApp extends StatelessWidget { 
  @override 
  Widget build(BuildContext context) { 
    return MaterialApp( 
      debugShowCheckedModeBanner: false, 
      title: 'Student Attendance App', 
      home: AttendanceScreen(), 
    ); 
  } 
} 
 
class AttendanceScreen extends StatefulWidget { 
  @override 
  _AttendanceScreenState createState() => _AttendanceScreenState(); 
} 
 
class _AttendanceScreenState extends State<AttendanceScreen> { 
  // List of students 
  List<String> students = ["Ravi", "Sita", "John", "Fatima", 
"Rahul"]; 
 
  // Map to store attendance status 
  Map<String, bool> attendance = {}; 
 
  @override 
  void initState() { 
    super.initState(); 
    // Initially mark all as Absent 
    for (var student in students) { 
      attendance[student] = false; 
    } 
  } 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar( 
        title: Text("Student Attendance"), 
        backgroundColor: Colors.blue, 
      ), 
 
      body: ListView.builder( 
        itemCount: students.length, 
        itemBuilder: (context, index) { 
          String name = students[index]; 
          bool isPresent = attendance[name]!; 
 
          return Card( 
            margin: EdgeInsets.all(10), 
            child: ListTile( 
              title: Text(name, style: TextStyle(fontSize: 20)), 
              trailing: Switch( 
                value: isPresent, 
                onChanged: (value) { 
                  setState(() { 
                    attendance[name] = value; 
                  }); 
                }, 
              ), 
            ), 
          ); 
        }, 
      ), 
 
      floatingActionButton: FloatingActionButton( 
        child: Icon(Icons.check), 
        onPressed: () { 
          // Count present students 
          int presentCount = attendance.values.where((e) => 
e).length; 
 
          showDialog( 
            context: context, 
            builder: (_) => AlertDialog( 
              title: Text("Attendance Summary"), 
              content: Text( 
                "Total Students: ${students.length}\n" 
                "Present: $presentCount\n" 
                "Absent: ${students.length - presentCount}", 
                style: TextStyle(fontSize: 18), 
              ), 
              actions: [ 
                TextButton( 
                  onPressed: () => Navigator.pop(context), 
                  child: Text("OK"), 
                ) 
              ], 
            ), 
          ); 
}, 
), 
); 
} 
}
