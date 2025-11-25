import 'package:flutter/material.dart';
import 'package:flutter_assesgment/Providers/BookProvider.dart';
import 'package:flutter_assesgment/Screens/SearchScreen.dart';
import 'package:flutter_assesgment/Widgets/CustomCard.dart';

import 'package:provider/provider.dart';

class Booksstore extends StatelessWidget {
  const Booksstore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SearchPage()),
            );
          },
          icon: Icon(Icons.search, color: Colors.white),
        ),
        title: Text(
          "Books Store",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Consumer<Bookprovider>(
        builder: (context, myprovider, child) {
          var books = myprovider.book?.books;
          if (books == null) {
            myprovider.GetAllbooks();
            return CircularProgressIndicator();
          } else {
            return ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                return Custom_Card(books: books[index]);
              },
            );
          }
        },
      ),
    );
  }
}
