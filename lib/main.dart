import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.black,
    ).copyWith(
        primary: Colors.white,
        secondary: const Color.fromARGB(135, 33, 149, 243),
        surface: const Color.fromARGB(255, 8, 47, 78),
        error: const Color.fromARGB(146, 62, 65, 68)
    ),
    textTheme: const TextTheme(
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),

      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
      ),
    ),
),
home: const MyHomePage(title: "Profile Card"),

    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class Profile extends StatelessWidget{
  const Profile({super.key});

  @override
  Widget build(BuildContext context){
    return CircleAvatar(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      radius: 20,
      child: 
          Icon(Icons.person),
          
    );
  }
}

class Info extends StatelessWidget{
  const Info({super.key});

  @override
  Widget build(BuildContext context){
    return Column(
      children: [
        Text("Hiwot Abere",style: Theme.of(context).textTheme.titleMedium,),
        Text("Mobile Developer",style: Theme.of(context).textTheme.bodyMedium,),

      ],
    );
  }
}

class SelectButton extends StatelessWidget{
  
final bool isSelected;
final VoidCallback onPressed;

 const SelectButton({super.key,required this.isSelected,required this.onPressed});

  @override
  Widget build(BuildContext context){
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(isSelected? "Selected" : "Select",style: Theme.of(context).textTheme.bodyMedium,),
    );
  }
}



class _MyHomePageState extends State<MyHomePage> {
bool isSelected=false;
  void changeAvatar() {
    setState(() {
     
    });
  }
void toggleSelection(){
  setState(() {
    isSelected= !isSelected;
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
       
        title: Text(widget.title),
      ),
      body: Center(
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
        width: isSelected ? 300 : 250,
        decoration: BoxDecoration(
        color: isSelected ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.primary,
          border: Border.all(
            color: isSelected ? Theme.of(context).colorScheme.surface : Theme.of(context).colorScheme.error,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
  padding: const EdgeInsets.all(16.0),        
        child:
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
Profile(),
          const SizedBox(height:  10),
          Info(),
          const SizedBox(height:  10),
          SelectButton(
            isSelected: isSelected,
            onPressed: toggleSelection,
          ),
          ]
          
        ),
        ),
        )
      ),
      
    );
  }
}
