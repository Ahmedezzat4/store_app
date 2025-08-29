import 'package:flutter/material.dart';

class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final RatingModel? rating;

  ProductModel(
      {required this.id,
      required this.title,
      required this.price,
      required this.description,
      required this.category,
      required this.image,
      required this.rating});

  factory ProductModel.fromJson(jsonData) {
    return ProductModel(
        id: jsonData['id'] is int
            ? jsonData['id']
            : (jsonData['id'] as num).toInt(),
        price: jsonData['price'] is double
            ? jsonData['price']
            : jsonData['price'] is String
                ? double.parse(jsonData['price'])
                : (jsonData['price'] as num).toDouble(),
        // price: jsonData['price'] is double
        //     ? jsonData['price']
        //     : (jsonData['price'] as num).toDouble() ,
        title: jsonData['title'],
        description: jsonData['description'],
        category: jsonData['category'],
        image: jsonData['image'],
        rating: jsonData['rating'] == null
            ? null
            : RatingModel.fromJson(jsonData['rating']));
  }
}

class RatingModel {
  final double rate;
  final int count;

  RatingModel({
    required this.rate,
    required this.count,
  });

  factory RatingModel.fromJson(jsonDate) {
    return RatingModel(
      rate: jsonDate['rate'] is double
          ? jsonDate['rate']
          : (jsonDate['rate'] as num).toDouble(),
      count: jsonDate['count'] is int
          ? jsonDate['count']
          : (jsonDate['count'] as num).toInt(),
    );
  }
}
