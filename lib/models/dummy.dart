class ProductModel {
  int ?id;
  String? title;
  String ?description;
  double ?price;
  String ?thumbnail;

  ProductModel({
    this.id,
    this.title,
    this.description,
    this.price,
    this.thumbnail});

  factory ProductModel.fromJson (Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      price: json['price'].toDouble() ?? 0.0,
      thumbnail: json['thumbnail']?? ""
    );
  }  



}

