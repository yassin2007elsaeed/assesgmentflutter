import 'package:flutter/material.dart';
import 'package:flutter_assesgment/Providers/BookProvider.dart';
import 'package:flutter_assesgment/Screens/DetailsScreen.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
  SearchPage({super.key});
  @override
  Widget build(BuildContext context) {
    var op = Provider.of<Bookprovider>(listen: false, context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Book Store"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          TextField(
            onChanged: (v) {
              if (v.isNotEmpty || v != "") {
                op.Serch(v);
              } else {
                op.Filter = op.book;
              }
            },
            decoration: InputDecoration(
              labelText: "Search",
              hintText: "Enter Title of Book",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Consumer<Bookprovider>(
            builder: (context, value, child) {
              final books = value.Filter?.books;
              if (books == null) {
                return SizedBox();
              }
              return Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    final book = books[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Detailspage(book: books[index]),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 4,
                        color: Colors.grey,
                        child: ListTile(
                          title: Text(book.title),
                          subtitle: Text("${book.price}"),
                          leading: Image.network(
                            book.imageUrl,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.image),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("${book.rate ?? 0}"),
                              Icon(Icons.star),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  itemCount: books.length,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
