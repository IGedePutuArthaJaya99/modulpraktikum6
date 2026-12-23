import 'package:flutter/material.dart';
import 'package:modul6_103082400036/tech_model.dart';

class MyWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  List<TechModel> dataTech = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Text(
          "I Gede Putu Artha Jaya - 103082400036",
          style: TextStyle(fontSize: 16),
        ),
      ),
      body: dataTech.isEmpty
          ? Container()
          : ListView.builder(
              itemCount: dataTech.length,
              itemBuilder: (context, index) {
                TechModel item = dataTech[index];
                return ListTile(
                  leading: CircleAvatar(backgroundColor: Color(item.color!)),
                  title: Text(item.name),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${item.name} Clicked"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Platform: ${item.platform} | Lang: ${item.lang}"),
                      Text(
                        "${item.date?.day}/${item.date?.month}/${item.date?.year}",
                      ),
                    ],
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("FAB Clicked - I Gede Putu Artha Jaya"),
              action: SnackBarAction(
                label: "Add",
                onPressed: () {
                  _showAddFormDialog(context);
                },
              ),
              duration: Duration(seconds: 3),
            ),
          );
        },
      ),
    );
  }

  void _showAddFormDialog(BuildContext context) {
    final nameController = TextEditingController();
    final platformController = TextEditingController();
    final langController = TextEditingController();

    DateTime? selectedDate = null;
    int? selectedColors = null;

    List<Color> _listWarna = [
      Colors.red,
      Colors.deepPurple,
      Colors.blue,
      Colors.green,
      Colors.greenAccent,
      Colors.black,
      Colors.indigo,
    ];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Add New Tech",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextField(
                        controller: nameController,
                        decoration: InputDecoration(hintText: "Tech Name"),
                      ),

                      TextField(
                        controller: platformController,
                        decoration: InputDecoration(hintText: "Platform"),
                      ),

                      TextField(
                        controller: langController,
                        decoration: InputDecoration(hintText: "Lang"),
                      ),

                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              selectedDate == null
                                  ? "No Date Selected"
                                  : "${selectedDate?.day}/${selectedDate?.month}/${selectedDate?.year}",
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () async {
                              final DateTime? picked = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(999),
                                lastDate: DateTime(9999),
                              );
                              if (picked != null) {
                                setDialogState(() {
                                  selectedDate = picked;
                                });
                              }
                            },
                            child: Text("Select Date"),
                          ),
                        ],
                      ),

                      SizedBox(height: 12),
                      DropdownButtonFormField<Color>(
                        hint: Text("Choose Color"),
                        items: _listWarna.map((Color color) {
                          return DropdownMenuItem<Color>(
                            value: color,
                            child: Row(
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(color: color),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (color) {
                          setDialogState(() {
                            selectedColors = color?.value;
                          });
                        },
                      ),

                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("Cancel"),
                          ),

                          FilledButton(
                            onPressed: () {
                              if (nameController.text.isEmpty) {
                                return;
                              }
                              if (langController.text.isEmpty) {
                                return;
                              }
                              if (platformController.text.isEmpty) {
                                return;
                              }
                              if (selectedColors == null) {
                                return;
                              }
                              if (selectedDate == null) {
                                return;
                              }

                              setState(() {
                                dataTech.add(
                                  TechModel(
                                    name: nameController.text,
                                    platform: platformController.text,
                                    lang: langController.text,
                                    date: selectedDate,
                                    color: selectedColors,
                                  ),
                                );
                              });
                              Navigator.pop(context);
                            },
                            child: Text("Save"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}