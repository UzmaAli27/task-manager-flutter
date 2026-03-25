import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task_model.dart';
import 'add_edit_task_screen.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  Color getStatusColor(String status){
    switch(status){
      case "To-Do":
        return Colors.orange;
      case "In Progress":
        return Colors.blue;
      case "Done":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context){

    Widget highlightText(String text,String query){
      if(query.isEmpty)return Text(text);
      final start=text.toLowerCase().indexOf(query.toLowerCase());
      if(start==-1)return Text(text);
      final end=start+query.length;
      return RichText(
        text:TextSpan(
          style:const TextStyle(color:Colors.black,fontSize:16),
          children:[
            TextSpan(text:text.substring(0,start)),
            TextSpan(
              text:text.substring(start,end),
              style:const TextStyle(
                backgroundColor:Colors.yellow,
                fontWeight:FontWeight.bold,
              ),
            ),
            TextSpan(text:text.substring(end)),
          ],
        ),
      );
    }

    final provider=Provider.of<TaskProvider>(context);

    return Scaffold(

      appBar:AppBar(title:const Text("Task Manager")),

      body:ListView(
        padding:const EdgeInsets.only(bottom:90),
        children:[

          Padding(
            padding:const EdgeInsets.all(10),
            child:TextField(
              decoration:const InputDecoration(
                labelText:"Search by title",
                border:OutlineInputBorder(),
              ),
              onChanged:provider.updateSearchQuery,
            ),
          ),

          Padding(
            padding:const EdgeInsets.symmetric(horizontal:10),
            child:DropdownButtonFormField(
              value:provider.filterStatus,
              items:const[
                DropdownMenuItem(value:"All",child:Text("All")),
                DropdownMenuItem(value:"To-Do",child:Text("To-Do")),
                DropdownMenuItem(value:"In Progress",child:Text("In Progress")),
                DropdownMenuItem(value:"Done",child:Text("Done")),
              ],
              onChanged:(value)=>provider.updateFilterStatus(value!),
            ),
          ),

          const SizedBox(height:10),

          provider.filteredTasks.isEmpty
              ?const Center(
            child:Padding(
              padding:EdgeInsets.all(20),
              child:Text("No tasks yet"),
            ),
          )

              :Column(
            children:provider.filteredTasks.asMap().entries.map((entry){

              int index=entry.key;
              Task task=entry.value;
              bool isBlocked=provider.isTaskBlocked(task);

              return Card(
                elevation:4,
                shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(14)),
                color:isBlocked?Colors.grey.shade300:Colors.white,
                margin:const EdgeInsets.symmetric(horizontal:12,vertical:6),

                child:ListTile(
                  contentPadding:const EdgeInsets.all(12),

                  onTap:(){
                    if(isBlocked){
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content:Text("Complete dependency task first"))
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:(context)=>AddEditTaskScreen(task:task,index:index),
                      ),
                    );
                  },

                  title:highlightText(task.title,provider.searchQuery),

                  subtitle:Column(
                    mainAxisSize:MainAxisSize.min,
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children:[

                      Text(
                        task.description,
                        maxLines:2,
                        overflow:TextOverflow.ellipsis,
                      ),

                      Row(
                        children:[
                          const Icon(Icons.calendar_today,size:14,color:Colors.grey),
                          const SizedBox(width:5),
                          Text(task.dueDate.toLocal().toString().split(' ')[0]),
                        ],
                      ),

                      const SizedBox(height:4),

                      Container(
                        padding:const EdgeInsets.symmetric(horizontal:8,vertical:4),
                        decoration:BoxDecoration(
                          color:getStatusColor(task.status),
                          borderRadius:BorderRadius.circular(6),
                        ),
                        child:Text(
                          task.status,
                          style:const TextStyle(color:Colors.white,fontSize:12),
                        ),
                      ),

                      if(task.blockedBy!=null)
                        Padding(
                          padding:const EdgeInsets.only(top:4),
                          child:Text("Blocked by: ${task.blockedBy}"),
                        ),

                    ],
                  ),

                  trailing:IconButton(
                    icon:const Icon(Icons.delete),
                    onPressed:()=>provider.deleteTask(index),
                  ),

                ),
              );

            }).toList(),
          ),

        ],
      ),

      floatingActionButton:FloatingActionButton.extended(
        onPressed:(){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:(context)=>const AddEditTaskScreen(),
            ),
          );
        },
        backgroundColor:Colors.white,
        elevation:8,
        shape:RoundedRectangleBorder(
          borderRadius:BorderRadius.circular(14),
          side:const BorderSide(color:Colors.blue,width:1.8),
        ),
        icon:const Icon(Icons.add,color:Colors.black),
        label:const Text(
          "Add Task",
          style:TextStyle(
            color:Colors.black,
            fontWeight:FontWeight.bold,
          ),
        ),
      ),

    );
  }
}