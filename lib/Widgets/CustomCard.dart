import 'package:flutter/material.dart';
import 'package:flutter_assesgment/Models/BookModel.dart';
import 'package:flutter_assesgment/Screens/DetailsScreen.dart';

class Custom_Card extends StatelessWidget {
  const Custom_Card({
    super.key,
    required this.books,
  });

  final Books books;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=> Detailspage(book: books,)));
      },
      child: Card(
        elevation: 5,
        child: ListTile(
          leading: Image.network(
            books.imageUrl,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.image),
          ),
      
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(books.author),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(books.description),
          ),
          trailing: Text(books.price.toString()),
        ),
      ),
    );
  }
}


