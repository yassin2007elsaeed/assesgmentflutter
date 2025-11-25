

class Books {
  final int id;
  final String imageUrl;
  final num price;
  final String title;
  final String author;
  final String description;
  final num rate;

  Books({
    required this.id,
    required this.imageUrl,
    required this.price,
    required this.title,
    required this.author,
    required this.description,
    required this.rate,
  });
}

class Booksmodel {
  final List<Books> books;

  Booksmodel({required this.books});
  factory Booksmodel.fromJeson(List jeson) {
    List<Books> temp = jeson.map<Books>((item) {
      return Books(
        id: item["id"],
        imageUrl: item["imageUrl"],
        price: item["price"],
        title: item["title"],
        author: item["author"],
        description: item["description"],
        rate: item["rate"],
      );
    }).toList();
    return Booksmodel(books: temp);
  }
}
