import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';

class AddEditTaskScreen extends StatefulWidget{
  final Task? task;
  final int? index;
  const AddEditTaskScreen({super.key,this.task,this.index});

  @override
  State<AddEditTaskScreen> createState()=>_AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen>{

  final titleController=TextEditingController();
  final descriptionController=TextEditingController();

  DateTime? selectedDate;
  String status="To-Do";
  String? blockedBy;

  Future<void> loadDraft()async{
    final prefs=await SharedPreferences.getInstance();
    titleController.text=prefs.getString("draftTitle")??"";
    descriptionController.text=prefs.getString("draftDescription")??"";
  }

  Future<void> saveDraft()async{
    final prefs=await SharedPreferences.getInstance();
    prefs.setString("draftTitle",titleController.text);
    prefs.setString("draftDescription",descriptionController.text);
  }

  Future<void> clearDraft()async{
    final prefs=await SharedPreferences.getInstance();
    prefs.remove("draftTitle");
    prefs.remove("draftDescription");
  }

  @override
  void initState(){
    super.initState();

    if(widget.task!=null){
      titleController.text=widget.task!.title;
      descriptionController.text=widget.task!.description;
      selectedDate=widget.task!.dueDate;
      status=widget.task!.status;
      blockedBy=widget.task!.blockedBy;
    }else{
      loadDraft();
    }
  }

  @override
  Widget build(BuildContext context){

    final provider=Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar:AppBar(title:Text(widget.task==null?"Add Task":"Edit Task")),

      body:SingleChildScrollView(
        padding:const EdgeInsets.all(14),

        child:Column(
          children:[

            TextField(
              controller:titleController,
              decoration:const InputDecoration(labelText:"Title"),
              onChanged:(_)=>saveDraft(),
            ),

            const SizedBox(height:12),

            TextField(
              controller:descriptionController,
              decoration:const InputDecoration(labelText:"Description"),
              maxLines:2,
              onChanged:(_)=>saveDraft(),
            ),

            const SizedBox(height:14),

            Row(
              children:[
                const Icon(Icons.calendar_today,size:18,color:Colors.grey),
                const SizedBox(width:8),
                Text(selectedDate==null?"Select Due Date":selectedDate.toString().split(" ")[0]),
                const Spacer(),

                ElevatedButton(
                  onPressed:()async{

                    final pickedDate=await showDatePicker(
                      context:context,
                      initialDate:selectedDate??DateTime.now(),
                      firstDate:DateTime.now(),
                      lastDate:DateTime(2100),
                    );

                    if(pickedDate!=null){
                      setState(()=>selectedDate=pickedDate);
                    }

                  },
                  child:const Text("Pick Date"),
                )

              ],
            ),

            const SizedBox(height:14),

            DropdownButtonFormField(
              value:status,
              decoration:const InputDecoration(labelText:"Status"),
              items:const[
                DropdownMenuItem(value:"To-Do",child:Text("To-Do")),
                DropdownMenuItem(value:"In Progress",child:Text("In Progress")),
                DropdownMenuItem(value:"Done",child:Text("Done")),
              ],
              onChanged:(value)=>status=value!,
            ),

            const SizedBox(height:14),

            DropdownButtonFormField(
              value:blockedBy,
              decoration:const InputDecoration(labelText:"Blocked By"),
              items:provider.tasks
                  .where((task)=>task.title!=titleController.text)
                  .map((task){
                return DropdownMenuItem(
                  value:task.title,
                  child:Text(task.title),
                );
              }).toList(),
              onChanged:(value)=>blockedBy=value,
            ),

            const SizedBox(height:30),

            provider.isSaving
                ?const CircularProgressIndicator()
                :SizedBox(
              width:double.infinity,
              child:ElevatedButton(
                style:ElevatedButton.styleFrom(
                  padding:const EdgeInsets.symmetric(vertical:14),
                  shape:RoundedRectangleBorder(
                    borderRadius:BorderRadius.circular(12),
                  ),
                ),

                onPressed:()async{

                  if(titleController.text.isEmpty||descriptionController.text.isEmpty||selectedDate==null){

                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content:Text("Fill all fields"))
                    );

                    return;
                  }

                  await(
                      widget.task==null
                          ?provider.addTask(
                        Task(
                          title:titleController.text,
                          description:descriptionController.text,
                          dueDate:selectedDate!,
                          status:status,
                          blockedBy:blockedBy,
                        ),
                      )
                          :provider.updateTask(
                        widget.index!,
                        Task(
                          title:titleController.text,
                          description:descriptionController.text,
                          dueDate:selectedDate!,
                          status:status,
                          blockedBy:blockedBy,
                        ),
                      )
                  );

                  await clearDraft();

                  Navigator.pop(context);

                },

                child:Text(widget.task==null?"Save Task":"Update Task"),
              ),
            )

          ],
        ),
      ),
    );
  }
}