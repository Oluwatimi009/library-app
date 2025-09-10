import 'dart:io';
import 'package:appwrite/appwrite.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:library_app/config/appwrite.dart';
import 'package:path_provider/path_provider.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  TextEditingController categoryEditingController = TextEditingController();
  TextEditingController titleEditingController = TextEditingController();
  TextEditingController yearEditingController = TextEditingController();
  TextEditingController isbnEditingController = TextEditingController();
  TextEditingController authorEditingController = TextEditingController();
  TextEditingController descriptionEditingController = TextEditingController();
  String? categoryController;

  final List<String> categories = [
    "Fiction",
    "Non-Fiction",
    "Science Fiction (Sci-Fi)",
    "Fantasy",
    "Mystery / Crime / Thriller",
    "Romance",
    "Horror",
    "Young Adult (YA)",
    "Childrens Books",
    "Humor / Comedy",
    "Historical Fiction",
    "Drama",
    "Poetry",
    "Philosophy",
    "Religion / Spirituality",
    "Business / Finance / Economics",
    "Self-Help / Personal Development",
    "Health / Fitness / Wellness",
    "Cookbooks / Food",
    "Travel",
    "Science / Technology",
    "Education / Academic / Textbooks",
    "Art / Photography / Design",
    "Music",
    "Sports",
    "Biographies / Memoirs",
    "History",
    "Nature / Environment",
  ];

  File? book;
  File? image;
  bool isLoading = false;

  Future<File?> pickFile(List<String> extentions) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: extentions,
      withData: true,
    );
    if (result != null) {
      var file = result.files.single;

      if (file.path != null) {
        final Directory appDocumentsDir =
            await getApplicationDocumentsDirectory();
        String newFilePath =
            "${appDocumentsDir.path}/${file.name}.${file.extension}";

        return await File(file.path!).copy(newFilePath);
      }
      return null;
    } else {
      return null;
    }
  }

  Future<String?> uploadFile(File file, String filename) async {
    print("im in upload file");
    try {
      var uploadedFile = await AppwriteConfig.storage.createFile(
        bucketId: AppwriteConfig.bucketId,
        fileId: ID.unique(),
        file: InputFile.fromPath(path: file.path, filename: filename),
        onProgress: (UploadProgress) {
          final progress = (UploadProgress.progress).toStringAsFixed(2);
          print("Uploading: $progress%");
        },
      );
      return AppwriteConfig.getFileUrl(
        bucketId: AppwriteConfig.bucketId,
        fileId: uploadedFile.$id,
      );
    } on AppwriteException catch (e) {
      print("${e.message}");
      return null;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  createBook() async {
    try {
      setState(() {
        isLoading = true;
      });
      if (book != null && image != null) {
        String? bookUrl = await uploadFile(
          book!,
          "${titleEditingController.text} Book/pdf",
        );
        String? imageUrl = await uploadFile(
          image!,
          "${titleEditingController.text} Preview Image",
        );

        await AppwriteConfig.tablesDB.createRow(
          databaseId: AppwriteConfig.databaseId,
          tableId: AppwriteConfig.bookId,
          rowId: ID.unique(),
          data: {
            "title": titleEditingController.text,
            "author": authorEditingController.text,
            "description": descriptionEditingController.text,
            "publishedYear": yearEditingController.text,
            "isbn": isbnEditingController.text,
            "category": categoryController,
            "previewUrl": imageUrl,
            "bookurl": bookUrl,
          },
        );
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Book uploaded successfully!")));
        setState(() {
          isLoading = false;
        });
      }
    } on AppwriteException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("${e.message}")));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.grey[200],
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 5),
                        Text("Book Name", style: TextStyle(fontSize: 20)),
                        TextField(
                          controller: titleEditingController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text("Author", style: TextStyle(fontSize: 20)),
                        TextField(
                          controller: authorEditingController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text("Description", style: TextStyle(fontSize: 20)),
                        TextField(
                          controller: descriptionEditingController,
                          maxLines: 3,

                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text("Year Published", style: TextStyle(fontSize: 20)),
                        TextField(
                          controller: yearEditingController,
                          onTap: () async {
                            var pickedDate = await showDatePicker(
                              context: context,
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now(),
                            );
                            if (pickedDate != null) {
                              yearEditingController.text =
                                  pickedDate.year.toString();
                            }
                          },
                          readOnly: true,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text("ISBN", style: TextStyle(fontSize: 18)),
                        TextField(
                          controller: isbnEditingController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text("Category/Genre", style: TextStyle(fontSize: 20)),
                        // TextField(
                        //   decoration: InputDecoration(
                        //     border: OutlineInputBorder(
                        //       borderRadius: BorderRadius.circular(10),
                        //     ),
                        //   ),
                        // ),
                        DropdownButtonFormField(
                          decoration: InputDecoration(
                            hintText: "Pick Your Category",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          items:
                              categories
                                  .map(
                                    (category) => DropdownMenuItem(
                                      value: category,
                                      child: Text(category),
                                    ),
                                  )
                                  .toList(),
                          onChanged: (value) {
                            setState(() {
                              categoryController = value;
                            });
                          },
                        ),

                        SizedBox(height: 5),
                        Text(
                          "Upload Cover Image",
                          style: TextStyle(fontSize: 20),
                        ),
                        SizedBox(height: 10),
                        image != null
                            ? Container(
                              child: Image(
                                image: FileImage(File(image!.path!)),
                              ),
                            )
                            : GestureDetector(
                              onTap: () async {
                                image = await pickFile(["jpg", "png", "jpeg"]);
                                setState(() {});
                              },
                              child: Container(
                                height: 45,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Center(
                                  child: Text(
                                    "Upload Image",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        SizedBox(height: 10),
                        book != null
                            ? Container(
                              height: 200,
                              child: Stack(
                                children: [
                                  PDFView(filePath: book!.path),
                                  Positioned(
                                    right: 10,
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          book = null;
                                        });
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            : GestureDetector(
                              onTap: () async {
                                book = await pickFile(["pdf", "docs"]);
                                setState(() {});
                              },
                              child: Container(
                                height: 45,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Center(
                                  child: Text(
                                    "Upload Book (PDF)",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        SizedBox(height: 20),
                        GestureDetector(
                          onTap: createBook,
                          child:
                              isLoading
                                  ? Center(child: CircularProgressIndicator())
                                  : Container(
                                    height: 45,
                                    decoration: BoxDecoration(
                                      color: Colors.orange,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "save Book",
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
