import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; 
class ListaExterna extends StatelessWidget {
  const ListaExterna ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Text("Externa"),
          Expanded(child: lista())
        ],
      ),
    );
  }
}
//lee una api
Future <List> leerMusica(String url) async {
  final respuesta = await http.get(Uri.parse(url));

  return json.decode(respuesta.body)['musica'];


}

showDialog(){
  
}
//widget lsita
Widget lista(){
  String url ="https://jritsqmet.github.io/web-api/musica.json";
  return FutureBuilder(future: leerMusica(url), builder:(context, snapshot) {
    if (snapshot.hasData){
      final data = snapshot.data!;

      return ListView.builder( itemCount: data.length, itemBuilder:(context, index) {
        final cancion = data[index];

        return Card(
          child: ListTile(
            title: Text(cancion['title']),
            subtitle: Image.network(cancion['media']['cover_image'],width: 75,),
            //ejercicio: cuando se precionado funcion llamado muestre un modal nombre año 
            onTap: (){
             // mostrarModalCancion(context,cancion);
            },
          ),
        ); // ListTile
      }); // ListView.builder

    }else{
      return CircularProgressIndicator();
    }
  }); // FutureBuilder
}