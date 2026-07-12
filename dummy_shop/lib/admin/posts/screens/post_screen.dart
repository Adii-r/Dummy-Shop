import 'package:flutter/material.dart';
import 'delete_post_screen.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      body: Padding(
        padding: const EdgeInsets.all(30),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Posts",
              style: TextStyle(
                fontFamily: "Poppins",
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,

                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minWidth: 1150,
                    ),

                    child: SingleChildScrollView(
                      child: DataTable(
                        columnSpacing: 80,
                        horizontalMargin: 30,
                        headingRowHeight: 60,
                        dataRowMinHeight: 65,
                        dataRowMaxHeight: 65,

                        columns: const [

                          DataColumn(
                            label: Text("Post"),
                          ),

                          DataColumn(
                            label: Text("Author"),
                          ),

                          DataColumn(
                            label: Text("Tags"),
                          ),

                          DataColumn(
                            label: Text("Reactions"),
                          ),

                          DataColumn(
                            label: Text("Comments"),
                          ),

                          DataColumn(
                            label: Text("Actions"),
                          ),
                        ],

                        rows: [

                          postRow(
                            context,
                            "Flutter is amazing!",
                            "Emily",
                            "flutter, mobile",
                            "245",
                            "32",
                          ),

                          postRow(
                            context,
                            "Top 5 programming tips",
                            "Michael",
                            "coding",
                            "180",
                            "21",
                          ),

                          postRow(
                            context,
                            "MacBook Air review",
                            "Sarah",
                            "review, apple",
                            "320",
                            "58",
                          ),

                          postRow(
                            context,
                            "Best headphones in 2026",
                            "John",
                            "audio",
                            "156",
                            "17",
                          ),

                          postRow(
                            context,
                            "Gaming setup tour",
                            "Alex",
                            "gaming",
                            "402",
                            "64",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static DataRow postRow(
      BuildContext context,
      String post,
      String author,
      String tags,
      String reactions,
      String comments,
      ) {
    return DataRow(
      cells: [

        DataCell(
          SizedBox(
            width: 260,
            child: Text(
              post,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),

        DataCell(Text(author)),

        DataCell(Text(tags)),

        DataCell(Text(reactions)),

        DataCell(Text(comments)),

        DataCell(
          IconButton(
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.red,
            ),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const DeletePostDialog(),
              );
            },
          ),
        ),
      ],
    );
  }
}