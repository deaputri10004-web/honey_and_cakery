
import 'package:flutter/material.dart';

import '../data/products.dart';
import '../data/product_storage.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Product> productList;

  final List<String> categories = [
    'All',
    'Pastry',
    'Donuts',
    'Cupcake',
    'Cake',
  ];

  String selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    productList = List<Product>.from(products);
    loadSavedProducts();
  }

  // MEMUAT DATA PRODUK
  Future<void> loadSavedProducts() async {
    final savedProducts = await ProductStorage.loadProducts();

    if (!mounted) return;

    if (savedProducts != null) {
      setState(() {
        productList = savedProducts;
      });
    }
  }

  // MENYIMPAN DATA PRODUK
  Future<void> saveProductData() async {
    await ProductStorage.saveProducts(productList);
  }

  // FILTER KATEGORI
  List<Product> get filteredProducts {
    if (selectedCategory == 'All') {
      return productList;
    }

    return productList
        .where((product) => product.category == selectedCategory)
        .toList();
  }

  // CREATE DAN UPDATE PRODUK
  void showProductForm({Product? product, int? index}) {
    final nameController =
        TextEditingController(text: product?.name ?? '');

    final descriptionController =
        TextEditingController(text: product?.description ?? '');

    final imageController =
        TextEditingController(text: product?.image ?? '');

    final formKey = GlobalKey<FormState>();

    String selectedProductCategory =
        product?.category ?? 'Pastry';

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
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Produk',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Nama produk harus diisi';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      DropdownButtonFormField<String>(
                        initialValue: selectedProductCategory,
                        decoration: const InputDecoration(
                          labelText: 'Kategori',
                          border: OutlineInputBorder(),
                        ),
                        items: categories
                            .where((category) => category != 'All')
                            .map((category) {
                          return DropdownMenuItem<String>(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedProductCategory = value;
                            });
                          }
                        },
                      ),

                      const SizedBox(height: 12),

                      TextFormField(
                        controller: descriptionController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Deskripsi',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Deskripsi harus diisi';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      TextFormField(
                        controller: imageController,
                        decoration: const InputDecoration(
                          labelText: 'URL Gambar',
                          hintText: 'https://...',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'URL gambar harus diisi';
                          }

                          final uri = Uri.tryParse(value.trim());

                          if (uri == null ||
                              !uri.hasAuthority ||
                              (uri.scheme != 'http' &&
                                  uri.scheme != 'https')) {
                            return 'Masukkan URL gambar yang valid';
                          }

                          return null;
                        },
                      ),
                    ],
                  ),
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
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    final newProduct = Product(
                      name: nameController.text.trim(),
                      category: selectedProductCategory,
                      description: descriptionController.text.trim(),
                      image: imageController.text.trim(),
                    );

                    setState(() {
                      if (product == null) {
                        productList.add(newProduct);
                      } else if (index != null) {
                        productList[index] = newProduct;
                      }
                    });

                    final messenger = ScaffoldMessenger.of(context);

                    await saveProductData();

                    if (!mounted || !dialogContext.mounted) return;

                    Navigator.pop(dialogContext);

                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(
                          product == null
                              ? 'Produk berhasil ditambahkan'
                              : 'Produk berhasil diperbarui',
                        ),
                      ),
                    );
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
    ).then((_) {
      nameController.dispose();
      descriptionController.dispose();
      imageController.dispose();
    });
  }

  // DELETE PRODUK
  void deleteProduct(int index) {
    final product = filteredProducts[index];
    final originalIndex = productList.indexOf(product);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Produk'),
          content: Text(
            'Apakah kamu yakin ingin menghapus ${product.name}?',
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
              onPressed: () async {
                setState(() {
                  productList.removeAt(originalIndex);
                });

                final messenger = ScaffoldMessenger.of(context);

                await saveProductData();

                if (!mounted || !dialogContext.mounted) return;

                Navigator.pop(dialogContext);

                messenger.showSnackBar(
                  const SnackBar(
                    content: Text('Produk berhasil dihapus'),
                  ),
                );
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  // DETAIL PRODUK
  void showProductDetail(Product product) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(product.name),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  product.image,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      height: 180,
                      child: Center(
                        child: Icon(Icons.cake, size: 60),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 12),

                Text('Kategori: ${product.category}'),

                const SizedBox(height: 8),

                Text(product.description),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayedProducts = filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Honey & Cakery',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Tentang',
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'Honey & Cakery',
                applicationVersion: '1.0.0',
                children: const [
                  Text(
                    'Aplikasi katalog produk bakery '
                    'untuk melihat dan mengelola produk.',
                  ),
                ],
              );
            },
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LOGO HONEY & CAKERY
          Container(
            width: double.infinity,
            color: const Color(0xFFF2EADF),
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Image.asset(
              'assets/images/icon.png',
              height: 190,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 100,
                  child: Center(
                    child: Icon(
                      Icons.cake_outlined,
                      size: 65,
                      color: Colors.brown,
                    ),
                  ),
                );
              },
            ),
          ),

          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              'Our Products',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // FILTER KATEGORI
          SizedBox(
            height: 55,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 8,
                  ),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    selectedColor: Colors.brown.shade200,
                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          // DAFTAR PRODUK
          Expanded(
            child: displayedProducts.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada produk.',
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: displayedProducts.length,
                    itemBuilder: (context, index) {
                      final product = displayedProducts[index];
                      final originalIndex =
                          productList.indexOf(product);

                      return ProductCard(
                        product: product,
                        onTap: () {
                          showProductDetail(product);
                        },
                        onEdit: () {
                          showProductForm(
                            product: product,
                            index: originalIndex,
                          );
                        },
                        onDelete: () {
                          deleteProduct(index);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),

      // TOMBOL TAMBAH PRODUK
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showProductForm();
        },
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Produk'),
      ),
    );
  }
}
