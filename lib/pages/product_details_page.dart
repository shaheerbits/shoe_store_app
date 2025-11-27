import 'package:custom_01/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductDetailsPage extends StatefulWidget {
  final Map<String, dynamic> product;
  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int selectedSize = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Details')),

      body: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(),

            Text(
              widget.product['title'] as String,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            SizedBox(height: 24),

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(widget.product['image'] as String, width: 300),
            ),

            SizedBox(height: 24),

            const Spacer(),

            ClipRRect(
              borderRadius: BorderRadiusGeometry.directional(
                topStart: Radius.circular(24),
                topEnd: Radius.circular(24),
              ),
              child: ColoredBox(
                color: Color.fromRGBO(25, 25, 25, 1),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 24),

                      Text(
                        '\$${widget.product['price'].toString()}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 16),

                      SizedBox(
                        width: 250,
                        height: 70,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: widget.product['sizes'].length,
                          itemBuilder: (context, index) {
                            final size = widget.product['sizes'][index];
                            return Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedSize = size;
                                  });
                                },
                                child: Chip(
                                  backgroundColor: selectedSize == size
                                      ? Theme.of(context).colorScheme.tertiary
                                      : null,
                                  label: Text(size.toString()),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 16),

                      ElevatedButton.icon(
                        onPressed: () {
                          Map<String, dynamic> product = widget.product;

                          Provider.of<CartProvider>(
                            context,
                            listen: false,
                          ).addToCart({
                            'id': product['id'],
                            'title': product['title'],
                            'image': product['image'],
                            'size': selectedSize,
                          });

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Added to Cart!'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsetsGeometry.symmetric(
                            horizontal: 36,
                            vertical: 18,
                          ),
                          side: BorderSide(width: 2, color: Colors.white10),
                        ),

                        icon: Icon(Icons.shopping_cart),

                        label: Text(
                          'Add to cart',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),

                      SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
