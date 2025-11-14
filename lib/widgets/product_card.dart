import 'package:flutter/material.dart';

// GREEN COLOR CONSTANTS
const Color kGreatGreen = Color(0xFF10B981);
const Color kRichBlack = Color(0xFF1D1F24);
const Color kLightGreen = Color(0xFF6EE7B7);

class ProductCard extends StatelessWidget {
  final String productName;
  final double price;
  final String imageUrl;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.black, // ✅ BLACK BORDER
            width: 1.0, // ✅ BORDER THICKNESS
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Card(
            color: Colors.white, // ✅ WHITE CARD BACKGROUND
            elevation: 0, // ✅ REMOVE CARD SHADOW SINCE WE HAVE CONTAINER BORDER
            margin: EdgeInsets.zero, // ✅ REMOVE CARD MARGIN
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: SizedBox(
              height: 220,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Image - Exactly half using Expanded
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: const Border(
                          bottom: BorderSide(
                            color: Colors.black, // ✅ BLACK BORDER BETWEEN IMAGE AND TEXT
                            width: 1.0,
                          ),
                        ),
                        color: Colors.grey[50],
                      ),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(kGreatGreen), // ✅ GREEN LOADING
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: kLightGreen.withOpacity(0.3), // ✅ LIGHT GREEN FALLBACK
                            child: Center(
                              child: Icon(
                                Icons.shopping_bag,
                                size: 40,
                                color: kGreatGreen, // ✅ GREEN ICON
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Text content - Exactly half using Expanded
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Product Name - BLACK
                          Text(
                            productName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 19,
                              height: 1.3,
                              color: Colors.black, // ✅ BLACK PRODUCT TITLE
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),

                          // Price - BLACK
                          Text(
                            '₱${price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 19,
                              color: Colors.black, // ✅ BLACK PRICE
                              fontWeight: FontWeight.bold,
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
      ),
    );
  }
}