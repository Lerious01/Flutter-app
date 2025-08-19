import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:web_admin/views/side_bar_screen.dart/widgets/category_list_widgets.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  static const String routeName = '/categories';

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {

  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final _formKey = GlobalKey<FormState>();
  

  dynamic _imageFile;
  String? _fileName;
  late String _categoryName;

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true, // Ensure file bytes are loaded
    );
    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _imageFile = result.files.first.bytes;
        _fileName = result.files.first.name;
      });
    }
  }

  Future<String> uploadImageToStorage(dynamic image)async{
    Reference ref = _storage.ref().child("Categories").child(_fileName!);
    UploadTask uploadTask = ref.putData(image,
    SettableMetadata(contentType: 'image/png'));
    TaskSnapshot snap =  await uploadTask;
    String downloadUrl = await snap.ref.getDownloadURL();
    return downloadUrl;
  }

  uploadToFirestore()async{
    if(_formKey.currentState!.validate()) {
      if(_imageFile != null){
        String imageUrl = await uploadImageToStorage(_imageFile);
        _firestore.collection('categories').doc(_fileName).set({
          'name': _categoryName,
          'image': imageUrl,
        });
      }
    }
    setState(() {
      _imageFile = null;
      _fileName = null;
      _categoryName = '';
    });
  }

  Icon get uploadIcon => Icon(Icons.upload_file, size: 30, color: Colors.blue);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(15.0),
              child: Text(
                'Categories',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(
              color: Colors.grey,
              thickness: 2,
              height: 20,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  width: 250,
                  height: 250,
                  child: Card(
                    color: Color.fromARGB(255, 180, 169, 169),
                    elevation: 5,
                    margin: EdgeInsets.all(20.0),
                    child: Padding(
                      padding: EdgeInsets.all(30.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _imageFile != null
                              ? Image.memory(
                                  _imageFile!,
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                )
                              : Text(
                            'Upload Image',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),

                          ),                          
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 200,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter a category name";
                        }else if (value.length < 3) {
                          return "Category name must be at least 3 characters long";
                        }else if (value.length > 20) {
                          return "Category name must not exceed 20 characters";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        _categoryName = value;
                      },
                      decoration: InputDecoration(
                        hintText: 'Enter Category Name',
                        labelText: 'Category Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                      ),
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                TextButton(onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    uploadToFirestore();
                    // Upload the category
        
                  }
                },
                child: Text('Save'))
              ],
            ),
        
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 20.0),
              child: ElevatedButton(
                onPressed: () {
                  // Add your onPressed code here
                  _pickFile();
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(20.0),
                  backgroundColor: const Color.fromARGB(255, 110, 253, 44),
                ),
                child: const Text(
                  'Upload Category',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            SizedBox(height: 20),
            CategoryListWidgets()

          ],
        ),
      ),
    );
  }
}
