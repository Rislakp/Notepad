import 'package:flutter/material.dart';
import 'package:notepad/controller/note_provider.dart';
import 'package:notepad/model/note_model.dart';
import 'package:provider/provider.dart';

class EditNoteScreen extends StatefulWidget {
  final Note note;

  const EditNoteScreen({
    super.key,
    required this.note, required int index,
  });

  @override
  State<EditNoteScreen> createState() =>
      _EditNoteScreenState();
}

class _EditNoteScreenState
    extends State<EditNoteScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();

    titleController =
        TextEditingController(text: widget.note.title);

    descriptionController =
        TextEditingController(
      text: widget.note.content,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: const Color(0xFFF7F7FF),
      appBar: AppBar(
         backgroundColor: const Color(0xFFF7F7FF),
        title: const Text("Edit Note",
            style: TextStyle(
               color: Color(0xFF1B1B5C),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            )),
         elevation: 0,
         centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: "Title",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: descriptionController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Description",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                context
                    .read<NoteProvider>()
                    .editNote(
                      widget.note.id,
                      titleController.text,
                      descriptionController.text,
                    );

                Navigator.pop(context);
              },
               style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1B1B5C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Update",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  )),
            )
          ],
        ),
      ),
    );
  }
}