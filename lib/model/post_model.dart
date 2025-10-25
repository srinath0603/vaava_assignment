// To parse this JSON data, do
//
//     final postModel = postModelFromJson(jsonString);

import 'dart:convert';

PostModel postModelFromJson(String str) => PostModel.fromJson(json.decode(str));

String postModelToJson(PostModel data) => json.encode(data.toJson());

class PostModel {
   final int userId;
   final int id;
   final String title;
   final String body;
     final String username;

    PostModel({
         required this.userId,
        required this.id,
       required this.title,
        required this.body,
        required this.username,

    });

    PostModel copyWith({
        int? userId,
        int? id,
        String? title,
        String? body,
        String? username,
    }) => 
        PostModel(
            userId: userId ?? this.userId,
            id: id ?? this.id,
            title: title ?? this.title,
            body: body ?? this.body,
            username: username ?? this.username
        );

    factory PostModel.fromJson(Map<String, dynamic> json,{String? username}) => PostModel(
        userId: json["userId"],
        id: json["id"],
        title: json["title"],
        body: json["body"],
         username: username ?? "",
    );

    Map<String, dynamic> toJson() => {
        "userId": userId,
        "id": id,
        "title": title,
        "body": body,
        "username":username,

    };
}
