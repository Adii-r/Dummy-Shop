import 'package:flutter/material.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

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
              "Users",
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
                      minWidth: 1100,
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
                            label: Text("User"),
                          ),

                          DataColumn(
                            label: Text("Username"),
                          ),

                          DataColumn(
                            label: Text("Email"),
                          ),

                          DataColumn(
                            label: Text("Role"),
                          ),

                          DataColumn(
                            label: Text("Actions"),
                          ),
                        ],

                        rows: [

                          userRow(
                            "Emily Johnson",
                            "emilyj",
                            "emily@gmail.com",
                            "Customer",
                          ),

                          userRow(
                            "Michael Brown",
                            "michael",
                            "michael@gmail.com",
                            "Customer",
                          ),

                          userRow(
                            "Sarah Wilson",
                            "sarah",
                            "sarah@gmail.com",
                            "Customer",
                          ),

                          userRow(
                            "John Smith",
                            "johnsmith",
                            "john@gmail.com",
                            "Admin",
                          ),

                          userRow(
                            "Alex Carter",
                            "alex",
                            "alex@gmail.com",
                            "Customer",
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

  static DataRow userRow(
      String name,
      String username,
      String email,
      String role,
      ) {
    return DataRow(
      cells: [

        DataCell(Text(name)),

        DataCell(Text(username)),

        DataCell(Text(email)),

        DataCell(
          Chip(
            label: Text(role),
          ),
        ),

        DataCell(
          IconButton(
            icon: const Icon(
              Icons.visibility_outlined,
              color: Colors.blue,
            ),
            tooltip: "View",
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}