import 'package:flutter/widgets.dart';
import 'package:notepad/model/note_model.dart';

class NoteProvider extends ChangeNotifier {

  List<Note> _notes =[];

  List<Note> get notes => _notes;

void addNote(String title, String content){
  _notes.add(Note(title: title, content: content, id: _notes.length));
  notifyListeners();
}
void deleteNote(int index){
  _notes.removeAt(index);
  notifyListeners();
}
void editNote(int index, String title, String content){
  _notes[index].title = title;
  _notes[index].content = content;
  notifyListeners();
}
}