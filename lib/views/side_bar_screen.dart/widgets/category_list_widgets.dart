import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CategoryListWidgets extends StatelessWidget {
  const CategoryListWidgets({super.key});

  @override
  Widget build(BuildContext context) {

    final Stream<QuerySnapshot> categoriesStream = FirebaseFirestore.instance.collection('categories').snapshots();

    return StreamBuilder<QuerySnapshot>(
      stream: categoriesStream,
      builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (snapshot.hasError) {
          return Text('Something went wrong');
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text("Loading");
        }
        return GridView.builder(
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            crossAxisCount: 8,
            childAspectRatio: 1.2, // Increased to prevent overflow

          ),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (BuildContext context, int index) {
            Map<String, dynamic> data = snapshot.data!.docs[index].data()! as Map<String, dynamic>;

            // Add null safety checks
            String imageUrl = data['image'] ?? '';
            String categoryName = data['name'] ?? 'Unknown Category';

            // Debug print for image URL
            // ignore: avoid_print
            print('Category $index imageUrl: $imageUrl');

            return Container(
              padding: EdgeInsets.all(4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min, // Prevent overflow
                children: [
                  Expanded(
                    flex: 3,
                    child: Image.network(imageUrl),
                  ),
                  SizedBox(height: 2),
                  Expanded(
                    flex: 1,
                    child: Text(
                      categoryName,
                      style: TextStyle(fontSize: 10),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}