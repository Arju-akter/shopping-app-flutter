import 'package:ecomapp/core/constainsts/my_colors.dart';
import 'package:ecomapp/models/product_quantity_model.dart';
import 'package:ecomapp/providers/cart_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CartProductItem extends StatelessWidget {
  final ProductQuantityModel productquantity;
  const CartProductItem({
    super.key,
    required this.productquantity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 18.0),
      padding: const EdgeInsets.only(bottom: 18.0),
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: MyColors.inputborder))),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              height: 80.0,
              width: 80.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.r),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(productquantity.product.image ??
                      "https://picsum.photos/200"),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    productquantity.product.title ?? "No title",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: MyColors.primarycolor,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 7.0),
                    child: Text(
                      productquantity.product.category ?? "No category",
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                        color: MyColors.secondarycolor,
                      ),
                    ),
                  ),
                  Text(
                    "\$${productquantity.product.price}",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: MyColors.primarycolor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () =>
                        Provider.of<CartProvider>(context, listen: false)
                            .addProduct(productquantity.product),
                    child: Container(
                      decoration: BoxDecoration(
                        color: MyColors.primarycolor,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8.r),
                            bottomLeft: Radius.circular(8.r)),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    alignment: Alignment.center,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: MyColors.primarycolor,
                    ),
                    child: Consumer<CartProvider>(
                      builder: (context, cartProvider, child) => Text(
                        productquantity.quantity.toString(),
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () =>
                        Provider.of<CartProvider>(context, listen: false)
                            .removeProduct(productquantity.product),
                    child: Container(
                      decoration: BoxDecoration(
                        color: MyColors.primarycolor,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(8.r),
                            bottomRight: Radius.circular(8.r)),
                      ),
                      child: const Icon(
                        Icons.remove,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
