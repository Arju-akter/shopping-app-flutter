import 'package:ecomapp/core/constainsts/my_colors.dart';
import 'package:ecomapp/core/widgets/circle_button.dart';
import 'package:ecomapp/models/product_model.dart';
import 'package:ecomapp/pages/providers/wish_list_provider.dart';
import 'package:ecomapp/providers/cart_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class DetailsPage extends StatelessWidget {
  final ProductModel product;
  const DetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              _Header(
                imageUrl: product.image ?? "https://picsum.photos/200",
                product: product,
              ),
              _Title(title: product.title ?? "No Title", product: product),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  product.description ?? "No Description",
                  style: TextStyle(fontSize: 16.sp, color: MyColors.inputhint),
                ),
              ),
            ],
          ),
        ),

        /// ADD TO CART
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(left: 32),
          child: SizedBox(
            width: double.infinity,
            height: 56.h,
            child: ElevatedButton(
              onPressed: () {
                Provider.of<CartProvider>(
                  context,
                  listen: false,
                ).addProduct(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Product added to cart")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: MyColors.primarycolor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40.r),
                ),
              ),
              child: Text(
                "Add to Cart | \$${product.price}",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ---------------- TITLE + QUANTITY ---------------- */

class _Title extends StatelessWidget {
  final String title;
  final ProductModel product;

  const _Title({required this.title, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w600),
            ),
          ),
          Consumer<CartProvider>(
            builder: (context, cart, _) => Row(
              children: [
                InkWell(
                  onTap: () => cart.removeProduct(product),
                  child: const Icon(Icons.remove),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    cart.countProduct(product).toString(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => cart.addProduct(product),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* ---------------- HEADER WITH ❤️ WISHLIST ---------------- */

class _Header extends StatelessWidget {
  final String imageUrl;
  final ProductModel product;

  const _Header({required this.imageUrl, required this.product});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          height: 380,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(imageUrl),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 44),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// BACK
              InkWell(
                onTap: () => context.pop(),
                child: CircleButton(icon: const Icon(Icons.arrow_back)),
              ),

              /// ❤️ WISHLIST
              Consumer<WishlistProvider>(
                builder: (context, wishlist, _) {
                  final isFav = wishlist.isInWishlist(product);
                  return InkWell(
                    onTap: () {
                      wishlist.toggleWishlist(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isFav
                                ? "Removed from Wishlist"
                                : "Added to Wishlist",
                          ),
                        ),
                      );
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.favorite,
                        color: isFav ? Colors.red : MyColors.secondarycolor,
                      ),
                    ),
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
