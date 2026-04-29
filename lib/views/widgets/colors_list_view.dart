import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubits/cubit/add_notes_cubit_cubit.dart';

class ColorItem extends StatelessWidget {
  const ColorItem({super.key, required this.isSelected, required this.color});
  final bool isSelected ;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return isSelected? CircleAvatar(
       radius: 32,
        backgroundColor: Colors.white,
      child: CircleAvatar(
        radius: 29,
        backgroundColor: color,
      ),
    ):CircleAvatar(
       radius: 32,
        backgroundColor: color,
      );
  }
}

class ColorsListView extends StatefulWidget {
   ColorsListView({super.key });
 

  @override
  State<ColorsListView> createState() => _ColorsListViewState();
}

class _ColorsListViewState extends State<ColorsListView> {
   int currentIndex=0;
   List<Color> colors=[
     Colors.blue,
     Colors.red,
     Colors.green,
     Colors.yellow,
     Colors.purple,
     Colors.orange,
     Colors.brown,
     Colors.pink,
     Colors.teal,
     Colors.cyan,
   ];
  @override
Widget build(BuildContext context) {
  return SizedBox(
    height: 2*32.0, // ارتفاع العنصر (نصف قطر الدائرة * 2)
    child: ListView.builder(
      scrollDirection: Axis.horizontal, // الاتجاه أفقي
      itemCount: colors.length, // عدد العناصر (غيري الرقم حسب احتياجك)
      itemBuilder: (context, index) {
        return Padding(
          padding:  EdgeInsets.symmetric(horizontal: 4),
          child: GestureDetector(
            onTap: (){
              setState(() {
                currentIndex=index;
               BlocProvider.of<AddNotesCubitCubit>(context).color = colors[index];
              });
            },
            child: ColorItem(
              color: colors[index],
              isSelected:currentIndex==index,
            ),
          ),
        );
      },
    ),
  );
}
}