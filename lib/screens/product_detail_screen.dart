import 'package:flutter/material.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';

// GREEN COLOR CONSTANTS
const Color kGreatGreen = Color(0xFF10B981); // Beautiful green color
const Color kLightGreen = Color(0xFF6EE7B7); // Light green accent
const Color kRichBlack = Color(0xFF1D1F24);
const Color kOffWhite = Color(0xFFF8F4F0);

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> productData;
  final String productId;

  const ProductDetailScreen({
    super.key,
    required this.productData,
    required this.productId,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  void _incrementQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // ✅ NULL-SAFE DATA EXTRACTION - FIXED THE ERROR
    final String name = widget.productData['name']?.toString() ?? 'Product Name';
    final String description = widget.productData['description']?.toString() ?? 'No description available';
    final String imageUrl = widget.productData['imageUrl']?.toString() ?? '';
    final double price = (widget.productData['price'] as num?)?.toDouble() ?? 0.0;

    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: kOffWhite, // ✅ GREEN THEME BACKGROUND
      appBar: AppBar(
        title: Text(
          name,
          style: const TextStyle(
            color: kRichBlack,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white, // ✅ WHITE APP BAR
        foregroundColor: kGreatGreen, // ✅ GREEN BACK BUTTON
        elevation: 0,
        iconTheme: const IconThemeData(color: kGreatGreen), // ✅ GREEN ICONS
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Product Image
            Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                child: imageUrl.isEmpty
                    ? Container(
                  height: 300,
                  color: Color.lerp(kLightGreen, Colors.white, 0.7), // ✅ FIXED: Replaced withOpacity
                  child: Center(
                    child: Icon(
                      Icons.shopping_bag,
                      size: 100,
                      color: kGreatGreen, // ✅ GREEN FALLBACK ICON
                    ),
                  ),
                )
                    : Image.network(
                  imageUrl,
                  height: 300,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const SizedBox(
                      height: 300,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 300,
                      color: Color.lerp(kLightGreen, Colors.white, 0.7), // ✅ FIXED: Replaced withOpacity
                      child: Center(
                        child: Icon(
                          Icons.shopping_bag,
                          size: 100,
                          color: kGreatGreen, // ✅ GREEN FALLBACK ICON
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: kRichBlack,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Price
                  Text(
                    '₱${price.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: kGreatGreen, // ✅ GREEN PRICE
                    ),
                  ),
                  const SizedBox(height: 16),

                  const Divider(thickness: 1, color: Colors.grey),
                  const SizedBox(height: 16),

                  // Description Title
                  Text(
                    'About this item',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: kGreatGreen, // ✅ GREEN TITLE
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Description
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: kRichBlack,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Quantity Selector
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: kLightGreen, width: 1),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Select Quantity',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: kGreatGreen, // ✅ GREEN TEXT
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Decrement Button
                            Container(
                              decoration: BoxDecoration(
                                color: kLightGreen,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.remove, color: Colors.white),
                                onPressed: _decrementQuantity,
                                style: IconButton.styleFrom(
                                  backgroundColor: kLightGreen,
                                ),
                              ),
                            ),

                            // Quantity Display
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                '$_quantity',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: kRichBlack,
                                ),
                              ),
                            ),

                            // Increment Button
                            Container(
                              decoration: BoxDecoration(
                                color: kGreatGreen,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.add, color: Colors.white),
                                onPressed: _incrementQuantity,
                                style: IconButton.styleFrom(
                                  backgroundColor: kGreatGreen,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Add to Cart Button
                  ElevatedButton.icon(
                    onPressed: () {
                      cart.addItem(
                        widget.productId,
                        name,
                        price,
                        _quantity,
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Added $_quantity x $name to cart!'),
                          duration: const Duration(seconds: 2),
                          backgroundColor: kGreatGreen, // ✅ GREEN SNACKBAR
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
                    label: const Text(
                      'Add to Cart',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kGreatGreen, // ✅ GREEN BUTTON
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(fontSize: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 3,
                      shadowColor: Color.lerp(kGreatGreen, Colors.black, 0.3), // ✅ FIXED: Replaced withOpacity
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}