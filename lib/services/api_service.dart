import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hw6/models/dummy.dart';

class ApiService {
  final String url = "https://dummyjson.com/products";

  Future<List<ProductModel>> getdata() async {
    var uri = Uri.parse(url);
    var responce = await http.get(uri);
    var result = jsonDecode(responce.body);

    List<ProductModel> dList = [];

    for(var item in result ["products"]){
      ProductModel d1 = ProductModel.fromJson(item);
      dList.add(d1);
    }

    return dList;
  }
}