import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryModel {

  String id;
  String name;
  String image;
  String parentId;
  bool   isFeatured;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    this.parentId = '',
    required this.isFeatured,
  });

  //--Empty Helper Function : used to get return in factory model
  static CategoryModel empty() => CategoryModel (id: '', image: '', name: '', isFeatured: false);


  //--Convert model to Json to store data in  your firebase
  //in dart json is actually called map?  : function name is toJson
  Map <String, dynamic> toJson(){
    return{
      //key value, key is from firebase and value is here model variables
      'Name' : name,
      'Image' : image,
      'ParentId' : parentId,
      'IsFeatured' : isFeatured,

    };
  }

  //--Factory Method : Map Json document snapshot (Single value) from firebase to User Model  : receive values from firebase to here
  // to create multiple constructor or name constructor in dart we used factory method
  // name of this class is shopcategmodel and by this name we already have create a constructor

  factory CategoryModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
  if (document.data() != null) {
    //document.id is seprate second column
    //document.data is seprate and we are putting value of document.data into data
    final data = document.data()!;

    return CategoryModel(
      id: document.id,
      name: data['Name'] ?? '',
      image: data['Image'] ?? '',
      parentId: data['ParentId'] ?? '',
      isFeatured: data['IsFeatured'] ?? false,
      
    );
  }
  else{ return CategoryModel.empty(); }
}



}