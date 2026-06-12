import 'package:flutter/material.dart';
import 'package:notepad/controller/note_provider.dart';
import 'package:provider/provider.dart';


class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {

  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

@override
void dispose() {
  titleController.dispose();
  contentController.dispose();
  super.dispose();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7FF),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Add Note",
          style: TextStyle(
            color: Color(0xFF1B1B5C),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ElevatedButton(
              onPressed: () {
                Provider.of<NoteProvider>(context, listen: false).addNote(
                  titleController.text,
                  contentController.text,
                );
                 Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1B1B5C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Note Title",
                hintStyle: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,),
                border: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: contentController,
              style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                hintText: "start writing...",
                hintStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.bold,
                ),
                border: InputBorder.none,
              ),
            ),

            
          ],
        ),
      ),
    );
  }
}
