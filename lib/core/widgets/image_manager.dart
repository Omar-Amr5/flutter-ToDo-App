import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageManager extends StatefulWidget {
  const ImageManager({super.key,
    required this.unselectedImageBuilder,
    required this.selectedImageBuilder,
    this.networkImageBuilder, required Function(dynamic path) onImageSelected
  });
  final Widget unselectedImageBuilder;
  final Widget Function(String imagePath) selectedImageBuilder;
  final Widget? networkImageBuilder;

  @override
  State<ImageManager> createState() => _ImageManagerState();
}

class _ImageManagerState extends State<ImageManager> {
  final ImagePicker picker = ImagePicker();
  XFile? image;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: pickImage,
      child: Builder(builder: (context){

        if(image != null){
          return widget.selectedImageBuilder(image!.path);
        }
        else if(widget.networkImageBuilder != null){
          return widget.networkImageBuilder!;
        }
        return widget.unselectedImageBuilder;
      }),
    );
  }

  pickImage ()async{
    // Pick an image.
    image = await picker.pickImage(source: ImageSource.gallery);
    setState(() {

    });
  }
}