import 'package:flutter/material.dart';
import 'package:flutter_application_6/models/cart.dart';
import 'package:flutter_application_6/models/product.dart';
import 'package:flutter_application_6/utilis/colors.dart';
import 'package:flutter_application_6/widgets/big_text.dart';
import 'package:flutter_application_6/widgets/small_text.dart';
import 'package:flutter_application_6/widgets/category_tabs.dart';
import 'package:flutter_application_6/pages/detail_page.dart';
import 'package:flutter_application_6/pages/cart_page.dart';

class MainFoodPage extends StatefulWidget {
  final CartModel cart;
  final VoidCallback onCartChanged;
  const MainFoodPage({super.key, required this.cart, required this.onCartChanged});

  @override
  State<MainFoodPage> createState() => _MainFoodPageState();
}

class _MainFoodPageState extends State<MainFoodPage> {
  ProductCategory selectedCategory = ProductCategory.donuts;

  @override
  Widget build(BuildContext context) {
    var scaffold = Scaffold(
      appBar: AppBar(

        title: Row(
          children: [
            BigText(text: "Donuts ", color: AppColors.yellowColor),
            BigText(text: "Yumi", color:  const Color(0xFFF7A1C4)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => CartPage(cart: widget.cart),
                ),
              );
              widget.onCartChanged();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          CategoryTabs(
            selectedCategory: selectedCategory,
            onCategorySelected: (category) {
              setState(() {
                selectedCategory = category;
              });
            },
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.78,
                ),
                itemCount: getProductsByCategory(selectedCategory).length,
                itemBuilder: (context, index) {
                  final products = getProductsByCategory(selectedCategory);
                  final product = products[index];
            return _DonutCard(
              product: product,
              onTap: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      product: product,
                      onAdd: (qty) {
                        widget.cart.add(product, quantity: qty);
                        widget.onCartChanged();
                      },
                    ),
                  ),
                );
              },
              onAdd: () {
                widget.cart.add(product, quantity: 1);
                widget.onCartChanged();
                final snack = SnackBar(
                  content: Text("Añadido ${product.name}"),
                  duration: const Duration(milliseconds: 800),
                );
                ScaffoldMessenger.of(context).showSnackBar(snack);
              },
            );
                },
              ),
            ),
          ),
        ],
      ),
    );
    return scaffold;
  }

}

class _DonutCard extends StatelessWidget {
  final Product product;
  final VoidCallback onAdd;
  final VoidCallback onTap;

  const _DonutCard({
    required this.product,
    required this.onAdd,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Color(product.colorHex),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          children: [
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 201, 225, 248).withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text("\$${product.price.toStringAsFixed(0)}",
                    style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 8),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Image.asset(product.imageAsset, fit: BoxFit.contain),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.name,
                          maxLines: 1,
                          style: const TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 16)),
                      const SizedBox(height: 2),
                      SmallText(text: product.brand),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(14, 4, 14, 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.favorite, color: Color.fromARGB(255, 253, 172, 218)),
                      InkWell(
                        onTap: onAdd,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 253, 172, 218),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}