import 'package:flutter/material.dart';
import 'package:notepad/controller/note_provider.dart';
import 'package:notepad/view/add_screen.dart';
import 'package:notepad/view/edit_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final noteProvider = Provider.of<NoteProvider>(context);

    return Scaffold(
       backgroundColor: const Color(0xFFF7F7FF),
      appBar: AppBar(
         backgroundColor: const Color(0xFFF7F7FF),
        title: const Text("Notes",
            style: TextStyle(
               color: Color(0xFF1B1B5C),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            )),
        
        ),
      body: ListView.builder(
        itemCount: noteProvider.notes.length,
        itemBuilder: (context, index) {
          final note = noteProvider.notes[index];
          return ListTile(
            title: Text(note.title),
            subtitle: Text(note.content),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  color: Colors.red,
                  icon: const Icon(Icons.delete),
                  onPressed: () => noteProvider.deleteNote(index),
                ),
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditNoteScreen(
                          note: note,
                          index: index,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddScreen()),
          );
        },
          backgroundColor: const Color(0xFF1B1B5C),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        child: const Icon(Icons.add,
            color: Colors.white,
          ),
      ),
    );
  }
}
