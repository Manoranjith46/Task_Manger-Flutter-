import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String alerts = "";
  List<String> tasks = [];
  TextEditingController txtController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Task Manager"),
          backgroundColor: Colors.blue,
        ),
        body: Column(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: txtController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text("Enter Your Task"),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    child: MaterialButton(
                      color: Colors.white38,
                      height: 50,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      onPressed: () {
                        setState(() { 
                          final input = txtController.text.trim();
                          if (input.isEmpty) {
                            alerts = "Enter a task";
                          } else if (!tasks.any((t) => t.toLowerCase() == input.toLowerCase())) {
                            tasks.add(input);
                            txtController.clear();
                            alerts = "";
                          } else {
                            alerts = "Task is already in List";
                            txtController.clear();
                          }
                        });
                      },
                      child: Text("Add"),
                    ),
                  ),
                ],
              ),
            ),
            Text(alerts,style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold)),
            Flexible( 
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index){
                  return Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Text(tasks[index],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                        ),
                      ),
                      MaterialButton(
                        padding: EdgeInsets.all(10),
                        color: Colors.white38,
                        height: 50,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Icon(Icons.delete,color: Colors.red,),
                        onPressed: () {
                          setState(() {
                            tasks.remove(tasks[index]);
                          });
                        }
                      )
                    ],
                  );
                }
              ),
            )

          ],
        ),
      ),
    );
  }
}
