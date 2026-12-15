import 'dart:convert';

import 'package:flutter/material.dart';

class Listalocal extends StatelessWidget {
  const Listalocal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Text("Hola"),
          Expanded(child: lista(context))
        ],
      ),
    );
  }
}

//LEE UN JSON LOCAL
//funcion sayncrna leer datos
Future <List> leerPersonajes(context) async {
  String jsonString = 
  await DefaultAssetBundle.of(context).loadString("assets/data/crash2.json");

  return json.decode(jsonString);

}


//WIDGET LISTA
Widget lista (context){
  return FutureBuilder(future: leerPersonajes(context), builder: (context, snapshot){
    if(snapshot.hasData){
      final data = snapshot.data!;

      return ListView.builder(itemCount: data.length, itemBuilder:(context, index){
      final personaje = data[index];

      return ListTile(
        title: Text(personaje['name']),
        subtitle: Text(personaje['description']),
        //mosytrat la imagne
        leading: Image.network(personaje['image']),
        trailing: IconButton(onPressed: (){}, icon: Icon(Icons.rocket)),
      );
      } );
    }else{
      return Text("No hay  datos");
    }
  });
}