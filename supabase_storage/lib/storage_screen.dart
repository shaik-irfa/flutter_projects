import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as p;

class StorageScreen extends StatefulWidget {
  const StorageScreen({super.key});

  @override
  State<StorageScreen> createState() => _StorageScreenState();
}

class _StorageScreenState extends State<StorageScreen> {
  final supabase = Supabase.instance.client;
  String uploadedurl= "";

  Future<void> uploadFile() async{
    final result=  await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any,
      withData: false,
    );
    if(result !=null || result!.files.single.path != null){
      final file = result.files.single;
      final filename= p.basename(file.name);
      final fileBytes= await File(file.path!).readAsBytes();
      await supabase.storage.from("studentfiles").uploadBinary(filename, fileBytes);

      final publicurl = supabase.storage.from("studentfiles").getPublicUrl(filename);

      setState(() {
        uploadedurl = publicurl;
      });
    }else{
      print("error");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("No files are selected")));
    }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sorage Screen"),
      ),
      body: Column(
        children: [
          ElevatedButton(onPressed: (){
            uploadFile();

          }, child: Text("upload")),
          SizedBox(height: 10,),
          Text("uploaded url :-$uploadedurl"),
        ],
      ),
    );
  }
}
