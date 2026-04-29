import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubits/cubit/cubit/notes_cubit.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/views/widgets/custom_appbar.dart';
import 'package:notes_app/views/widgets/custom_text_field.dart';

class EditNotViewBody extends StatefulWidget {
  const EditNotViewBody({super.key, this.note});
  final NoteModel ?note ;

  @override
  State<EditNotViewBody> createState() => _EditNotViewBodyState();
}

class _EditNotViewBodyState extends State<EditNotViewBody> {
String ? titel ,content ;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SizedBox(height: 20,),
          CustomAppBar(
            onPressed: () {
            widget.note?.title=titel??widget.note!.title;
            widget.note?.subTitle=content??widget.note!.subTitle;
              widget.note?.save();
              BlocProvider.of<NotesCubit>(  context).fetchAllNotes();
              Navigator.pop(context);
              
            },
            title: 'Edit Note', icon:Icons.check,  ),
          SizedBox(height: 50,),

          CustomTextField(
              onChanged: (value){
                titel=value;
              },
             
              
             maxLines: 1, hintText: widget.note!.title,
          ),
          SizedBox(height: 20,),
          CustomTextField(
              onChanged: (value){
                content=value;
              },
          
            maxLines: 5, hintText: widget.note!.subTitle,
          ),

        ],
      ),
    );
  }
}