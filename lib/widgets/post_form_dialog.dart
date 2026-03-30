import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostFormDialog extends StatefulWidget {

  final Post? post;

  const PostFormDialog({
    super.key,
    this.post,
  });

  @override
  State<PostFormDialog> createState() =>
      _PostFormDialogState();
}

class _PostFormDialogState
    extends State<PostFormDialog> {

  final titleController =
  TextEditingController();

  final bodyController =
  TextEditingController();

  bool isLoading = false;

  bool get isEdit =>
      widget.post != null;

  @override
  void initState() {
    super.initState();

    if (isEdit) {
      titleController.text =
          widget.post!.title;

      bodyController.text =
          widget.post!.body;
    }
  }

  Future<void> submit() async {

    if (titleController.text.isEmpty ||
        bodyController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("All fields required"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {

      if (isEdit) {

        await ApiService.updatePost(
          id: widget.post!.id,
          title:
          titleController.text,
          body:
          bodyController.text,
        );

      } else {

        await ApiService.createPost(
          title:
          titleController.text,
          body:
          bodyController.text,
          userId: 1,
        );

      }

      Navigator.pop(
          context,
          true);

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text("$e"),
        ),
      );

    } finally {

      setState(() {
        isLoading = false;
      });

    }
  }

  @override
  Widget build(
      BuildContext context) {

    return AlertDialog(

      title: Text(
        isEdit
            ? "Edit Post"
            : "Add Post",
      ),

      content: Column(
        mainAxisSize:
        MainAxisSize.min,
        children: [

          TextField(
            controller:
            titleController,
            decoration:
            const InputDecoration(
              labelText: "Title",
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller:
            bodyController,
            decoration:
            const InputDecoration(
              labelText: "Body",
            ),
          ),
        ],
      ),

      actions: [

        TextButton(
          onPressed: () =>
              Navigator.pop(context),
          child: const Text("Cancel"),
        ),

        ElevatedButton(
          onPressed:
          isLoading
              ? null
              : submit,
          child: isLoading
              ? const CircularProgressIndicator()
              : Text(
            isEdit
                ? "Update"
                : "Submit",
          ),
        ),
      ],
    );
  }
}