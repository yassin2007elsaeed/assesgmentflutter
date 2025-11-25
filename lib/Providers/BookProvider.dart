import 'package:flutter/material.dart';
import 'package:flutter_assesgment/Models/BookModel.dart';
import 'package:flutter_assesgment/Services/BookServices.dart';

class Bookprovider extends ChangeNotifier{
  Booksmodel ? book;
  Booksmodel ?Filter;

  Future<void> GetAllbooks()async{
    book = await Bookservices.getAllbook();
    notifyListeners();
  }
   Future<void> Serch( String q) async {

    Filter = await Bookservices.Search(q: q);
    notifyListeners();
  }
}