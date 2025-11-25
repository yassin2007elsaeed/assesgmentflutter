import 'package:flutter/material.dart';
import 'package:flutter_assesgment/Models/BookModel.dart';

class Detailspage extends StatelessWidget {
  final Books book;
   Detailspage({super.key, required this.book});
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
          appBar: AppBar(
            leading: IconButton(onPressed: (){
              Navigator.pop(context);
            }, icon: Icon(Icons.arrow_back)),
            centerTitle: true,
            title: Text("Details Page"),
          ),
          body: Column(
            children: [
            SizedBox(
              height: 200,
              width: double.infinity,
              child: Image.network(book.imageUrl,errorBuilder: (context, error, stackTrace) => Icon(Icons.image,size: 80,),)
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(book.author,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(book.title),
              ),
              
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("${book.price}"),
              ), 
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(book.description),
              )



            ],
          ),

    );
  }
}