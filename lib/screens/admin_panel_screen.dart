import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'admin_order_screen.dart';
import 'admin_chat_list_screen.dart';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();

  String _selectedImageType = 'url';
  String _selectedAssetImage = 'assets/images/wireless_mouse.jpg';

  final List<String> _availableAssets = [
    'assets/images/wireless_mouse.jpg',
    'assets/images/mechanical_keyboard.jpg',
    'assets/images/desk_lamp.jpg',
    'assets/images/wireless_earbuds.jpg',
    'assets/images/gaming_headset.jpg',
    'assets/images/laptop_stand.jpg',
    'assets/images/phone_holder.jpg',
    'assets/images/smart_watch.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Admin Options
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.shopping_bag),
                    title: const Text('Manage All Orders'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AdminOrderScreen(),
                        ),
                      );
                    },
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.chat),
                    title: const Text('View User Chats'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AdminChatListScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Add New Product Section
            const Text(
              'Add New Product',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Image Type Selection
                    Row(
                      children: [
                        Expanded(
                          child: ListTile(
                            title: const Text('URL Image'),
                            leading: Radio<String>(
                              value: 'url',
                              groupValue: _selectedImageType,
                              onChanged: (String? value) {
                                setState(() {
                                  _selectedImageType = value!;
                                });
                              },
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListTile(
                            title: const Text('Local Image'),
                            leading: Radio<String>(
                              value: 'asset',
                              groupValue: _selectedImageType,
                              onChanged: (String? value) {
                                setState(() {
                                  _selectedImageType = value!;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Image Preview
                    Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: _buildImagePreview(),
                    ),

                    const SizedBox(height: 16),

                    // URL Input
                    if (_selectedImageType == 'url') ...[
                      TextField(
                        controller: _imageUrlController,
                        decoration: const InputDecoration(
                          labelText: 'Image URL',
                          border: OutlineInputBorder(),
                          hintText: 'https://example.com/image.jpg',
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Asset Selection
                    if (_selectedImageType == 'asset') ...[
                      DropdownButtonFormField<String>(
                        value: _selectedAssetImage,
                        decoration: const InputDecoration(
                          labelText: 'Select Local Image',
                          border: OutlineInputBorder(),
                        ),
                        items: _availableAssets.map((String assetPath) {
                          return DropdownMenuItem<String>(
                            value: assetPath,
                            child: Text(assetPath.split('/').last),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedAssetImage = newValue!;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Product Name
                    TextField(
                      controller: _productNameController,
                      decoration: const InputDecoration(
                        labelText: 'Product Name',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Description
                    TextField(
                      controller: _descriptionController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Price
                    TextField(
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Price (₱)',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Upload Button
                    ElevatedButton.icon(
                      onPressed: _uploadProduct,
                      icon: const Icon(Icons.upload),
                      label: const Text('Upload Product'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    if (_selectedImageType == 'url' && _imageUrlController.text.isNotEmpty) {
      return Image.network(
        _imageUrlController.text,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
      );
    } else if (_selectedImageType == 'asset') {
      return Image.asset(
        _selectedAssetImage,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
      );
    } else {
      return const Icon(Icons.image, size: 50, color: Colors.grey);
    }
  }

  void _uploadProduct() async {
    final String name = _productNameController.text.trim();
    final String description = _descriptionController.text.trim();
    final String priceText = _priceController.text.trim();

    // Validation
    if (name.isEmpty || description.isEmpty || priceText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    if (_selectedImageType == 'url' && _imageUrlController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter image URL')),
      );
      return;
    }

    // Prepare product data
    Map<String, dynamic> productData = {
      'name': name,
      'description': description,
      'price': double.parse(priceText),
      'imageUrl': _selectedImageType == 'url'
          ? _imageUrlController.text
          : _selectedAssetImage,
      'category': 'Electronics',
      'stock': 50,
      'isAvailable': true,
      'createdAt': FieldValue.serverTimestamp(),
    };

    // Upload to Firebase
    try {
      await FirebaseFirestore.instance.collection('products').add(productData);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Product uploaded successfully!')),
      );

      // Clear form
      _clearForm();

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('❌ Error uploading product: $e')),
      );
    }
  }

  void _clearForm() {
    _productNameController.clear();
    _descriptionController.clear();
    _priceController.clear();
    _imageUrlController.clear();
    setState(() {
      _selectedImageType = 'url';
      _selectedAssetImage = _availableAssets.first;
    });
  }

  @override
  void dispose() {
    _productNameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }
}