import 'package:app_02/screens/listaExterna.dart';
import 'package:app_02/screens/listaLocal.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(AppListas());
}

class AppListas extends StatelessWidget {
  const AppListas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Cuerpo()
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: Text("Listas"),),
      
      body:Container(
        color: Color.fromARGB(255,157,231,121),
      child:Center(
      child:Column(mainAxisSize: MainAxisSize.min,
      children: [
        FilledButton(onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder:(context)=>Listalocal(),)),
        child: Text("Lista Local")),
        ElevatedButton(onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>ListaExterna(),)), child: Text("Lista Externa"))
      ],),
      )
      ),
    );
  }
}