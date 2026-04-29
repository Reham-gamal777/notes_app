import 'package:flutter/material.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/views/widgets/edit_not_view_body.dart';

class EditNoteView extends StatelessWidget {
  const EditNoteView({super.key, this.note});
  final NoteModel ?note ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
      body: SafeArea(child: EditNotViewBody(
        note: note,
      )),
    );
  }
}