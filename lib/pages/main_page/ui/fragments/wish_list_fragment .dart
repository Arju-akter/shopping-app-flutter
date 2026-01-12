import 'package:ecomapp/core/constainsts/my_colors.dart';
import 'package:ecomapp/models/product_model.dart';
import 'package:ecomapp/pages/providers/wish_list_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class WishListFragment extends StatelessWidget {
  const WishListFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Consumer<WishlistProvider>(
          builder: (context, wishlist, _) {
            /// EMPTY STATE
            if (wishlist.items.isEmpty) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _title(),
                  Expanded(child: _emptyState()),
                ],
              );
            }

            /// LIST STATE
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(),
                SizedBox(height: 16.h),
                Expanded(
                  child: ListView.builder(
                    itemCount: wishlist.items.length,
                    itemBuilder: (context, index) {
                      final product = wishlist.items[index];
                      return _WishlistItem(product: product);
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _title() {
    return Text(
      "My Wishlist",
      style: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
        color: MyColors.primarycolor,
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80.sp,
            color: MyColors.secondarycolor,
          ),
          SizedBox(height: 16.h),
          Text(
            "Your wishlist is empty",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: MyColors.primarycolor,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            "Tap the heart icon on products\nto save them here",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.sp, color: MyColors.secondarycolor),
          ),
        ],
      ),
    );
  }
}

/* ---------------- WISHLIST ITEM ---------------- */

class _WishlistItem extends StatelessWidget {
  final ProductModel product;
  const _WishlistItem({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MyColors.inputborder),
      ),
      child: Row(
        children: [
          /// IMAGE
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(
                  product.image ?? "https://picsum.photos/200",
                ),
              ),
            ),
          ),

          SizedBox(width: 12),

          /// INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title ?? "No Title",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: MyColors.primarycolor,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "\$${product.price}",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: MyColors.primarycolor,
                  ),
                ),
              ],
            ),
          ),

          /// REMOVE BUTTON
          IconButton(
            icon: const Icon(Icons.delete_outline),
            color: Colors.red,
            onPressed: () {
              Provider.of<WishlistProvider>(
                context,
                listen: false,
              ).toggleWishlist(product);
            },
          ),
        ],
      ),
    );
  }
}
