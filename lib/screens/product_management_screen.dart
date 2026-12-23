
import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductManagementScreen extends StatefulWidget {
  final List<Product> products;

  const ProductManagementScreen({
    super.key,
    required this.products,
  });

  @override
  State<ProductManagementScreen> createState() =>
      _ProductManagementScreenState();
}

class _ProductManagementScreenState
    extends State<ProductManagementScreen> {
  late List<Product> productList;

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageController = TextEditingController();

  String selectedCategory = 'Pastry';

  final List<String> categories = [
    'Pastry',
    'Donuts',
    'Cupcake',
    'Cake',
  ];

  @override
  void initState() {
    super.initState();
    productList = List<Product>.from(widget.products);
  }

  // CREATE DAN UPDATE PRODUK
  void showProductForm({Product? product, int? index}) {
    nameController.text = product?.name ?? '';
    descriptionController.text = product?.description ?? '';
    imageController.text = product?.image ?? '';

    selectedCategory = product?.category ?? 'Pastry';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                product == null ? 'Tambah Produk' : 'Edit Produk',
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Nama Produk',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      initialValue: selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'Kategori',
                        border: OutlineInputBorder(),
                      ),
                      items: categories.map((category) {
                        return DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedCategory = value;
                          });
                        }
                      },
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: descriptionController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Deskripsi',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: imageController,
                      decoration: const InputDecoration(
                        labelText: 'URL Gambar',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Batal'),
                ),

                ElevatedButton(
                  onPressed: () {
                    if (nameController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Nama produk harus diisi'),
                        ),
                      );
                      return;
                    }

                    final newProduct = Product(
                      name: nameController.text.trim(),
                      category: selectedCategory,
                      description: descriptionController.text.trim(),
                      image: imageController.text.trim().isEmpty
                          ? 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=800'
                          : imageController.text.trim(),
                    );

                    setState(() {
                      if (index == null) {
                        productList.add(newProduct);
                      } else {
                        productList[index] = newProduct;
                      }
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: Text(
                    product == null ? 'Simpan' : 'Update',
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // DELETE PRODUK
  void deleteProduct(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Produk'),
          content: Text(
            'Yakin ingin menghapus ${productList[index].name}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  productList.removeAt(index);
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),

      appBar: AppBar(
        title: const Text('Kelola Produk'),
        backgroundColor: const Color(0xFF795548),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, productList);
          },
        ),
      ),

      body: productList.isEmpty
          ? const Center(
              child: Text('Belum ada produk'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: productList.length,
              itemBuilder: (context, index) {
                final product = productList[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Image.network(
                      product.image,
                      width: 55,
                      height: 55,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.cake);
                      },
                    ),

                    title: Text(
                      product.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text(product.category),

                    trailing: Wrap(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.brown,
                          ),
                          onPressed: () {
                            showProductForm(
                              product: product,
                              index: index,
                            );
                          },
                        ),

                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            deleteProduct(index);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF795548),
        foregroundColor: Colors.white,
        onPressed: () {
          showProductForm();
        },
        icon: const Icon(Icons.add),
        label: const Text('Tambah Produk'),
      ),
    );
  }
}
