import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';
import '../widgets/post_form_dialog.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() =>
      _PostScreenState();
}

class _PostScreenState
    extends State<PostScreen> {

  late Future<List<Post>> posts;

  @override
  void initState() {
    super.initState();
    loadPosts();
  }

  void loadPosts() {
    posts =
        ApiService.getPosts();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Posts"),
      ),

      floatingActionButton:
      FloatingActionButton(

        child:
        const Icon(Icons.add),

        onPressed: () async {

          final result =
          await showDialog(
            context: context,
            builder: (_) =>
            const PostFormDialog(),
          );

          if (result == true) {
            setState(() {
              loadPosts();
            });
          }
        },
      ),

      body:
      FutureBuilder<List<Post>>(

        future: posts,

        builder:
            (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child:
              Text(snapshot.error.toString()),
            );
          }

          final data =
          snapshot.data!;

          return ListView.builder(

            itemCount:
            data.length,

            itemBuilder:
                (context, index) {

              final post =
              data[index];

              return Card(

                margin:
                const EdgeInsets.all(8),

                child: ListTile(

                  title:
                  Text(post.title),

                  subtitle:
                  Text(post.body),

                  trailing:
                  Row(

                    mainAxisSize:
                    MainAxisSize.min,

                    children: [

                      IconButton(
                        icon: const Icon(
                            Icons.edit),

                        onPressed:
                            () async {

                          final result =
                          await showDialog(
                            context:
                            context,

                            builder:
                                (_) =>
                                PostFormDialog(
                                  post:
                                  post,
                                ),
                          );

                          if (result ==
                              true) {
                            setState(() {
                              loadPosts();
                            });
                          }
                        },
                      ),

                      IconButton(
                        icon: const Icon(
                            Icons.delete),

                        onPressed:
                            () async {

                          await ApiService
                              .deletePost(
                              post.id);

                          setState(() {
                            loadPosts();
                          });
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}