import 'package:dio/dio.dart';
import 'package:flutter_assesgment/Models/BookModel.dart';

class Bookservices {
  static Dio dio = Dio();

  static Future<Booksmodel> getAllbook()async{
    try{
      Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");
      return Booksmodel.fromJeson(response.data);
    }
    on DioException catch(yasso){
      throw Exception(yasso.message);
    }
    catch(hima){
      throw Exception(hima);
    }
  }

 static Future<Booksmodel> Search({required String q})
  async{
    try{
      Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$q");
      return Booksmodel.fromJeson(response.data);
    }on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}