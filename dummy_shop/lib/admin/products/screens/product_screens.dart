import 'package:flutter/material.dart';
import 'add_product_screen.dart';
import 'delete_product_screen.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      body: Padding(
        padding: const EdgeInsets.all(30),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Row(
              children: [

                const Expanded(
                  child: Text(
                    "Products",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(0xff6FCF97),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => const AddProductDialog(),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text("Add Product"),
                ),
              ],
            ),

            const SizedBox(height: 25),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(20),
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
                          label: Text("Product"),
                        ),

                        DataColumn(
                          label: Text("Category"),
                        ),

                        DataColumn(
                          label: Text("Price"),
                        ),

                        DataColumn(
                          label: Text("Stock"),
                        ),

                        DataColumn(
                          label: Text("Rating"),
                        ),

                        DataColumn(
                          label: Text("Actions"),
                        ),
                      ],

                      rows: [

                        productRow(
                          context,
                          "iPhone 16",
                          "Phones",
                          "\$999",
                          "42",
                          "4.8",
                        ),

                        productRow(
                          context,
                          "MacBook Pro",
                          "Laptops",
                          "\$2399",
                          "18",
                          "4.9",
                        ),

                        productRow(
                          context,
                          "AirPods Pro",
                          "Accessories",
                          "\$249",
                          "64",
                          "4.7",
                        ),

                        productRow(
                          context,
                          "Gaming Mouse",
                          "Electronics",
                          "\$89",
                          "25",
                          "4.6",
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

  DataRow productRow(
      BuildContext context,
      String name,
      String category,
      String price,
      String stock,
      String rating,
      ) {
    return DataRow(
      cells: [

        DataCell(Text(name)),
        DataCell(Text(category)),
        DataCell(Text(price)),
        DataCell(Text(stock)),
        DataCell(Text(rating)),

        DataCell(
          Row(
            children: [

              IconButton(
                icon: const Icon(
                  Icons.edit_outlined,
                  color: Colors.blue,
                ),
                onPressed: () {},
              ),

              IconButton(
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) =>
                    const DeleteProductDialog(),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AddProductDialog extends StatelessWidget {
  const AddProductDialog({super.key});

  @override
  Widget build(BuildContext context) {

    return AlertDialog(

      title: const Text("Add Product"),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [

          TextField(
            decoration:
            InputDecoration(labelText: "Name"),
          ),

          TextField(
            decoration:
            InputDecoration(labelText: "Category"),
          ),

          TextField(
            decoration:
            InputDecoration(labelText: "Price"),
          ),

          TextField(
            decoration:
            InputDecoration(labelText: "Stock"),
          ),
        ],
      ),

      actions: [

        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),

        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Add"),
        ),
      ],
    );
  }
}

class DeleteProductDialog extends StatelessWidget {
  const DeleteProductDialog({super.key});

  @override
  Widget build(BuildContext context) {

    return AlertDialog(

      title: const Text("Delete Product"),

      content: const Text(
        "Are you sure you want to delete this product?",
      ),

      actions: [

        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
          child: const Text("Delete"),
        ),
      ],
    );
  }
}