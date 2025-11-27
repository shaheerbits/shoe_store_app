import "package:flutter/material.dart";
import 'package:custom_01/components/product_card.dart';
import 'package:custom_01/pages/product_details_page.dart';
import 'package:custom_01/store/products.dart';

class ExploreShoesPage extends StatefulWidget {
  const ExploreShoesPage({super.key});

  @override
  State<ExploreShoesPage> createState() => _ExploreShoesPageState();
}

class _ExploreShoesPageState extends State<ExploreShoesPage> {
  final filters = const ["All", "Sneakers", "Low SE", "Jordans"];
  late String selectedChip = filters[0];

  @override
  void initState() {
    super.initState();
    selectedChip = filters[0];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              spacing: 24,
              children: [
                Text(
                  'Saphire.',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hint: Text('Search'),
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Color.fromRGBO(25, 25, 25, 1),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(color: Colors.white10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(color: Colors.white10),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filters.length,
                itemBuilder: (context, index) {
                  final item = filters[index];

                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedChip = item;
                        });
                      },
                      child: Chip(
                        label: Text(item),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                          side: BorderSide(color: Colors.white10),
                        ),
                        backgroundColor: selectedChip == item
                            ? Theme.of(context).colorScheme.tertiary
                            : Color.fromRGBO(25, 25, 25, 1),
                      ),
                    ),
                  );
                },
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return ProductDetailsPage(product: product);
                          },
                        ),
                      );
                    },
                    child: ProductCard(product: product),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
