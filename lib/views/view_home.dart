import 'package:flutter/material.dart';

import 'package:notes_app/views/widgets/add_note_bottom_sheet.dart';
import 'package:notes_app/views/widgets/custom_appbar.dart';

import 'package:notes_app/views/widgets/notes_list_view.dart';

class ViewHome extends StatelessWidget {
  const ViewHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) {
             
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                );
                return AddNote();
              },
            );
          },
          backgroundColor: Colors.blue,
          child: Icon(Icons.add, color: Colors.white, size: 20),
        ),

        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 20),
              CustomAppBar(title: 'Note App', icon: Icons.search),
              Expanded(child: NotesListView()),
            ],
          ),
        ),
      );
    
  }
}
