import 'dart:convert';
import 'package:hsgdhjh/aboutus.dart';
import 'package:hsgdhjh/privacypolicies.dart';
import 'package:hsgdhjh/settings.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';


class Homefile extends StatefulWidget {
  const Homefile({super.key});

  @override
  State<Homefile> createState() => _Homefile();
}

class _Homefile extends State<Homefile> {

  void shareToWhatsApp() async {
    const message =
        "Check out this amazing app! 🌟\nDownload now: https://play.google.com/store/apps/details?id=com.example.hsgdhjh";

    final whatsappUrl = Uri.parse("whatsapp://send?text=${Uri.encodeComponent(message)}");

    try {
      bool launched = await launchUrl(
        whatsappUrl,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Could not open WhatsApp!"),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("WhatsApp is not installed on your device!"),
        ),
      );
    }
  }


  void _shareApp() {
    Share.share(
      'Check out this amazing To-Do App I made!\n\nDownload now: https://play.google.com/store/apps/details?id=com.example.finalproject',
      subject: 'FinalProject To-Do App',
    );
  }

  List<Map<String, dynamic>> _tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedTasks = prefs.getString('tasks');
    if (savedTasks != null) {
      setState(() {
        _tasks = List<Map<String, dynamic>>.from(json.decode(savedTasks));
      });
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('tasks', json.encode(_tasks));
  }

  void _addTask(String title, DateTime dateTime) {
    setState(() {
      _tasks.add({
        'title': title,
        'dateTime': dateTime.toIso8601String(),
        'isDone': false,
      });
    });
    _saveTasks();
  }

  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
    _saveTasks();
  }

  void _editTask(int index, String newTitle, DateTime newDateTime) {
    setState(() {
      _tasks[index]['title'] = newTitle;
      _tasks[index]['dateTime'] = newDateTime.toIso8601String();
    });
    _saveTasks();
  }

  void _toggleDone(int index) {
    setState(() {
      _tasks[index]['isDone'] = !_tasks[index]['isDone'];
    });
    _saveTasks();
  }

  void _showTaskDialog({int? index}) {
    TextEditingController titleController = TextEditingController(
        text: index != null ? _tasks[index]['title'] : '');
    DateTime selectedDateTime = index != null
        ? DateTime.parse(_tasks[index]['dateTime'])
        : DateTime.now();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(index == null ? 'Add Task' : 'Edit Task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Task Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(DateFormat('dd MMM, hh:mm a').format(selectedDateTime)),
                  IconButton(
                    icon: const Icon(Icons.calendar_month),
                    onPressed: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: selectedDateTime,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (date != null) {
                        final time = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.fromDateTime(selectedDateTime),
                        );
                        if (time != null) {
                          setState(() {
                            selectedDateTime = DateTime(
                              date.year,
                              date.month,
                              date.day,
                              time.hour,
                              time.minute,
                            );
                          });
                        }
                      }
                    },
                  )
                ],
              )
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.trim().isNotEmpty) {
                  if (index == null) {
                    _addTask(titleController.text.trim(), selectedDateTime);
                  } else {
                    _editTask(index, titleController.text.trim(), selectedDateTime);
                  }
                  Navigator.pop(context);
                }
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }

  String _getDay(DateTime date) {
    return DateFormat('EEEE').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('My To-Do List' , style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 30,
          color: Colors.white,
        ),),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: Padding(
          padding: const EdgeInsets.only(top: 20.0,right: 8,left: 8),
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage("assets/images/todo1.png"),
              ),
              SizedBox(height: 8,),
              Text("To Do well" , style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),),
              SizedBox(height: 8,),
              Text("alihassan931687@gmail.com" , style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),),
              SizedBox(height: 15,),
              Divider(),
              Card(color: Colors.white,
                child:GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>AboutUs()));

                    },
                    child:
                    ListTile(
                      title: Text("About US",style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black,
                      ),),
                      subtitle: Text("Learn more about this application" , style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),),
                      trailing: Icon(Icons.arrow_right_rounded),
                      leading: Icon(Icons.info),
                    )

                ),),
              SizedBox(height: 8,),
              Card(color: Colors.white,child:
              ListTile(
                onTap: _shareApp,
                title: Text("Share US",style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),),
                subtitle: Text("Share this app with your friends" , style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),),
                trailing: Icon(Icons.arrow_right_rounded),
                leading: Icon(Icons.share),
              ),),
              SizedBox(height: 8,),
              Card(color: Colors.white,child:
              GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>PrivacyPolici()));


                  },
                  child:
                  ListTile(
                    title: Text("Privacy Policy",style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black,
                    ),),
                    subtitle: Text("Read our privacy terms" , style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),),
                    trailing: Icon(Icons.arrow_right_rounded),
                    leading: Icon(Icons.privacy_tip),
                  )
              ),),
              SizedBox(height: 8,),
              Card(color: Colors.white,child:
              GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Settings()));
                  },
                  child:
                  ListTile(
                    title: Text("Settings",style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black,
                    ),),
                    subtitle: Text("Customize your preferences" , style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),),
                    trailing: Icon(Icons.arrow_right_rounded),
                    leading: Icon(Icons.settings),
                  )

              ),),
              SizedBox(height: 8,),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Row(
                  mainAxisAlignment:MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: shareToWhatsApp,
                      child: const CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage("assets/images/wimg1.png"),
                      ),
                    ),
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage("assets/images/fimg1.png"),
                    ),
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage("assets/images/iimg1.png"),
                    ),

                  ],
                ),
              )
            ],
          ),
        ),
      ),
      backgroundColor: Colors.green,
      body: _tasks.isEmpty
          ? const Center(
        child: Text(
          'No tasks added yet!',
          style: TextStyle(fontSize: 22, color: Colors.white),
        ),
      )
          : ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          final dateTime = DateTime.parse(task['dateTime']);
          final formattedDate = DateFormat('dd MMM, hh:mm a').format(dateTime);
          final day = _getDay(dateTime);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              leading: IconButton(
                icon: Icon(
                  task['isDone']
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: task['isDone'] ? Colors.green : Colors.grey,
                ),
                onPressed: () => _toggleDone(index),
              ),
              title: Text(
                task['title'],
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  decoration: task['isDone']
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              subtitle: Text('$formattedDate • $day' , style: TextStyle(
                fontSize: 12,
              ),),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blueAccent),
                    onPressed: () => _showTaskDialog(index: index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () {
                      showDialog(context: context, builder: (BuildContext context){
                        return AlertDialog(
                          title: Text("Delete Task"),
                          content: Text("Are you sure you want to delete this task?"),
                          actions: [
                            TextButton(onPressed: (){
                              Navigator.pop(context);
                            }, child: Text("Cancel")),
                            TextButton(onPressed: (){
                              Navigator.pop(context);
                              _deleteTask(index);
                            },
                                child: Text("Delete",style:
                                TextStyle(color: Colors.red),))
                          ],
                        );
                      });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskDialog(),
        child: const Icon(Icons.add,),
        backgroundColor: Colors.green[300],
      ),
    );
  }
}
