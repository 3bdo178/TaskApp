import 'package:flutter/material.dart';
import 'package:practice2/Providers/task_provider.dart';
import 'package:practice2/Widgets/custom_list_tile.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  //Mashy
  @override
  Widget build(BuildContext context) {
    TaskProvider taskProvider = Provider.of(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Todo List!",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        leading: Icon(Icons.checklist_outlined, color: Colors.white),
      ),
      body: Container(
        color: Colors.teal,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: Colors.white,
            ),
            child: Consumer<TaskProvider>(
              builder: (context, value, child) {
                if (value.taskModel == null) {
                  value.getTasksProivder();
                  return Center(child: CircularProgressIndicator());
                }
                return ListView.builder(
                  itemBuilder: (context, index) {
                    return CustomListTile(
                      task: value.taskModel!.todoList[index],
                      onDelete: () async {
                        await value.deleteTaskProvider(
                          id: value.taskModel!.todoList[index]["id"],
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(value.deleteTaskModel!.message),
                          ),
                        );
                        if (value.deleteTaskModel!.status) {
                          await value.getTasksProivder();
                        }
                      },
                      onEdit: () {
                        TextEditingController title = TextEditingController();
                        TextEditingController description =
                            TextEditingController();
                        GlobalKey<FormState> globalKey = GlobalKey();
                        title.text = value.taskModel!.todoList[index]["title"];
                        description.text =
                            value.taskModel!.todoList[index]["description"] ??
                            "";
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Update Task!",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 10),
                                Form(
                                  key: globalKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      CustomTextFormField(
                                        controller: title,
                                        label: "Title",
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "Title is required";
                                          }
                                        },
                                      ),
                                      SizedBox(height: 20),
                                      CustomTextFormField(
                                        controller: description,
                                        label: "Descrption (optional)",
                                      ),
                                      SizedBox(height: 30),
                                      ElevatedButton(
                                        onPressed: () async {
                                          if (globalKey.currentState!
                                              .validate()) {
                                            await value.updateTaskProvider(
                                              title: title.text,
                                              description: description.text,
                                              id: value
                                                  .taskModel!
                                                  .todoList[index]["id"],
                                            );
                                            if (taskProvider
                                                .updateTaskModel!
                                                .status) {
                                              await taskProvider
                                                  .getTasksProivder();
                                            }
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      taskProvider
                                                          .updateTaskModel!
                                                          .message,
                                                    ),
                                                  ),
                                                );
                                          }
                                        },
                                        child: Text("Update"),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    );
                  },
                  itemCount: value.taskModel!.todoList.length,
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          TextEditingController title = TextEditingController();
          TextEditingController description = TextEditingController();
          GlobalKey<FormState> globalKey = GlobalKey();
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Create a new Task!",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Form(
                    key: globalKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomTextFormField(
                          controller: title,
                          label: "Title",
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Title is required";
                            }
                          },
                        ),
                        SizedBox(height: 20),
                        CustomTextFormField(
                          controller: description,
                          label: "Descrption (optional)",
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () async {
                            if (globalKey.currentState!.validate()) {
                              await taskProvider.createTaskprovider(
                                title: title.text,
                                descrpition: description.text,
                              );
                              if (taskProvider.createTaskModel!.status) {
                                await taskProvider.getTasksProivder();
                              }
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    taskProvider.createTaskModel!.message,
                                  ),
                                ),
                              );
                            }
                          },
                          child: Text("Create"),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
        backgroundColor: Colors.redAccent,
        shape: CircleBorder(),
        child: Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class CustomTextFormField extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.label,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String? Function(String? value)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        label: Text(label),
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      controller: controller,
      validator: validator,
    );
  }
}
